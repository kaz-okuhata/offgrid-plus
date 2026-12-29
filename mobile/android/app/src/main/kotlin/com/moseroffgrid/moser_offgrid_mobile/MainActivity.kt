package com.moseroffgrid.moser_offgrid_mobile

import android.Manifest
import android.annotation.SuppressLint
import android.app.Activity
import android.content.ClipData
import android.content.Context
import android.content.Intent
import android.content.pm.PackageManager
import android.location.Location
import android.location.LocationManager
import android.net.Uri
import android.os.Build
import android.os.CancellationSignal
import android.os.Handler
import android.os.Looper
import androidx.core.app.ActivityCompat
import androidx.core.content.ContextCompat
import androidx.core.content.FileProvider
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import java.io.File

class MainActivity : FlutterActivity() {
    private val voiceChannelName = "moser/voice"
    private val widgetChannelName = "offgrid/widget"
    private val notificationPermissionCode = 7413
    private val coarseLocationPermissionCode = 7414
    private val exportPassportRequestCode = 7415
    private val importPassportRequestCode = 7416
    private val passportBackupFilename = "offgrid_travel_journal_backup.json"
    private var pendingPermissionResult: MethodChannel.Result? = null
    private var pendingLocationResult: MethodChannel.Result? = null
    private var pendingExportResult: MethodChannel.Result? = null
    private var pendingExportPayload: String? = null
    private var pendingImportResult: MethodChannel.Result? = null
    private var voiceInput: VoiceInput? = null

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        val voiceChannel = MethodChannel(flutterEngine.dartExecutor.binaryMessenger, voiceChannelName)
        voiceInput = VoiceInput(this, voiceChannel)
        voiceChannel.setMethodCallHandler { call, result ->
            when (call.method) {
                "startListening" -> {
                    val locale = call.argument<String>("locale") ?: "ja-JP"
                    voiceInput?.startListening(locale, result)
                }
                "stopListening" -> {
                    voiceInput?.stopListening()
                    result.success(null)
                }
                else -> result.notImplemented()
            }
        }
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, widgetChannelName)
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    "requestNotificationPermission" -> requestNotificationPermission(result)
                    "scheduleQuickAlarmNotification" -> {
                        val target = (call.argument<Number>("targetEpochMs") ?: 0).toLong()
                        val title = call.argument<String>("title") ?: "Off-Grid+ Alarm 2"
                        val body = call.argument<String>("body") ?: "Quick alarm time reached."
                        result.success(QuickAlarmNotify.schedule(this, target, title, body))
                    }
                    "cancelQuickAlarmNotification" -> {
                        QuickAlarmNotify.cancel(this)
                        result.success(true)
                    }
                    "setTravelNotifyConfig" -> {
                        val enabled = call.argument<Boolean>("enabled") ?: false
                        val lang = call.argument<String>("lang") ?: "en"
                        TravelNotify.saveConfig(this, enabled, lang)
                        result.success(true)
                    }
                    "syncSnapshot" -> {
                        val name = call.argument<String>("activeCityName") ?: ""
                        val tz = call.argument<String>("activeCityTz") ?: ""
                        TravelNotify.saveCity(this, name, tz)
                        result.success(true)
                    }
                    "shareImage" -> {
                        val bytes = call.argument<ByteArray>("bytes")
                        val filename = call.argument<String>("filename") ?: "offgrid-journey.png"
                        result.success(shareImage(bytes, filename))
                    }
                    "getCoarseLocation" -> {
                        val requestIfNeeded = call.argument<Boolean>("requestIfNeeded") ?: false
                        getCoarseLocation(requestIfNeeded, result)
                    }
                    "openExternalUrl" -> {
                        val url = call.argument<String>("url").orEmpty()
                        result.success(openExternalUrl(url))
                    }
                    "loadTravelJournalCloudBackup" -> {
                        result.success(loadTravelJournalBackupFile())
                    }
                    "saveTravelJournalCloudBackup" -> {
                        val payload = call.argument<String>("payload")
                        result.success(saveTravelJournalBackupFile(payload))
                    }
                    "exportTravelJournalFile" -> {
                        val payload = call.argument<String>("payload")
                        val filename = call.argument<String>("filename") ?: "offgrid-watch-passport.json"
                        exportTravelJournalViaSaf(payload, filename, result)
                    }
                    "importTravelJournalFile" -> {
                        importTravelJournalViaSaf(result)
                    }
                    else -> result.notImplemented()
                }
            }
    }

    private fun openExternalUrl(url: String): Boolean {
        if (!url.startsWith("https://")) return false
        return try {
            val intent = Intent(Intent.ACTION_VIEW, Uri.parse(url)).apply {
                addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
            }
            startActivity(intent)
            true
        } catch (_: Exception) {
            false
        }
    }

    private fun loadTravelJournalBackupFile(): String? {
        return try {
            val file = File(filesDir, passportBackupFilename)
            if (!file.exists() || file.length() <= 0L || file.length() > 5_000_000L) {
                null
            } else {
                file.readText(Charsets.UTF_8)
            }
        } catch (_: Exception) {
            null
        }
    }

    private fun saveTravelJournalBackupFile(payload: String?): Boolean {
        if (payload == null || payload.toByteArray(Charsets.UTF_8).size > 5_000_000) return false
        return try {
            val tmp = File(filesDir, "$passportBackupFilename.tmp")
            val dest = File(filesDir, passportBackupFilename)
            tmp.writeText(payload, Charsets.UTF_8)
            if (!tmp.renameTo(dest)) {
                dest.writeText(payload, Charsets.UTF_8)
                tmp.delete()
            }
            true
        } catch (_: Exception) {
            false
        }
    }

    @Suppress("DEPRECATION")
    private fun exportTravelJournalViaSaf(
        payload: String?,
        filename: String,
        result: MethodChannel.Result,
    ) {
        if (payload == null) {
            result.success(false)
            return
        }
        pendingExportResult?.success(false)
        pendingExportResult = result
        pendingExportPayload = payload
        val safeName = filename.replace("/", "_").ifBlank { "offgrid-watch-passport.json" }
        try {
            val intent = Intent(Intent.ACTION_CREATE_DOCUMENT).apply {
                addCategory(Intent.CATEGORY_OPENABLE)
                type = "application/json"
                putExtra(Intent.EXTRA_TITLE, safeName)
            }
            startActivityForResult(intent, exportPassportRequestCode)
        } catch (_: Exception) {
            pendingExportResult = null
            pendingExportPayload = null
            result.success(false)
        }
    }

    @Suppress("DEPRECATION")
    private fun importTravelJournalViaSaf(result: MethodChannel.Result) {
        pendingImportResult?.success(null)
        pendingImportResult = result
        try {
            val intent = Intent(Intent.ACTION_OPEN_DOCUMENT).apply {
                addCategory(Intent.CATEGORY_OPENABLE)
                type = "*/*"
                putExtra(Intent.EXTRA_MIME_TYPES, arrayOf("application/json", "text/plain"))
            }
            startActivityForResult(intent, importPassportRequestCode)
        } catch (_: Exception) {
            pendingImportResult = null
            result.success(null)
        }
    }

    @Suppress("DEPRECATION")
    override fun onActivityResult(requestCode: Int, resultCode: Int, data: Intent?) {
        when (requestCode) {
            exportPassportRequestCode -> {
                val cb = pendingExportResult
                val payload = pendingExportPayload
                pendingExportResult = null
                pendingExportPayload = null
                val uri = if (resultCode == Activity.RESULT_OK) data?.data else null
                if (uri == null || payload == null) {
                    cb?.success(false)
                    return
                }
                val ok = try {
                    contentResolver.openOutputStream(uri)?.use { out ->
                        out.write(payload.toByteArray(Charsets.UTF_8))
                        out.flush()
                    } != null
                } catch (_: Exception) {
                    false
                }
                cb?.success(ok)
                return
            }
            importPassportRequestCode -> {
                val cb = pendingImportResult
                pendingImportResult = null
                val uri = if (resultCode == Activity.RESULT_OK) data?.data else null
                if (uri == null) {
                    cb?.success(null)
                    return
                }
                val text = try {
                    contentResolver.openInputStream(uri)?.use { input ->
                        val bytes = input.readBytes()
                        if (bytes.size > 5_000_000) "" else String(bytes, Charsets.UTF_8)
                    } ?: ""
                } catch (_: Exception) {
                    ""
                }
                cb?.success(text)
                return
            }
        }
        super.onActivityResult(requestCode, resultCode, data)
    }

    private fun shareImage(bytes: ByteArray?, filename: String): Boolean {
        if (bytes == null || bytes.isEmpty()) return false
        return try {
            val safeName = filename.replace("/", "_").ifBlank { "offgrid-journey.png" }
            val dir = File(cacheDir, "share").apply { mkdirs() }
            val file = File(dir, safeName)
            file.writeBytes(bytes)
            val uri = FileProvider.getUriForFile(this, "$packageName.fileprovider", file)
            val send = Intent(Intent.ACTION_SEND).apply {
                type = "image/png"
                putExtra(Intent.EXTRA_STREAM, uri)
                clipData = ClipData.newRawUri("", uri)
                addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION)
            }
            val chooser = Intent.createChooser(send, null).apply {
                addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION)
            }
            startActivity(chooser)
            true
        } catch (_: Exception) {
            false
        }
    }

    private fun requestNotificationPermission(result: MethodChannel.Result) {
        if (TravelNotify.notificationsAllowed(this)) {
            result.success(true)
            return
        }
        if (Build.VERSION.SDK_INT < 33) {
            result.success(false)
            return
        }
        pendingPermissionResult?.success(false)
        pendingPermissionResult = result
        ActivityCompat.requestPermissions(
            this,
            arrayOf(Manifest.permission.POST_NOTIFICATIONS),
            notificationPermissionCode,
        )
    }

    private fun hasCoarseLocationPermission(): Boolean {
        return ContextCompat.checkSelfPermission(this, Manifest.permission.ACCESS_COARSE_LOCATION) ==
            PackageManager.PERMISSION_GRANTED ||
            ContextCompat.checkSelfPermission(this, Manifest.permission.ACCESS_FINE_LOCATION) ==
            PackageManager.PERMISSION_GRANTED
    }

    private fun getCoarseLocation(requestIfNeeded: Boolean, result: MethodChannel.Result) {
        if (!hasCoarseLocationPermission()) {
            if (!requestIfNeeded) {
                result.success(null)
                return
            }
            pendingLocationResult?.success(null)
            pendingLocationResult = result
            ActivityCompat.requestPermissions(
                this,
                arrayOf(Manifest.permission.ACCESS_COARSE_LOCATION),
                coarseLocationPermissionCode,
            )
            return
        }
        fetchCoarseLocationOnce(result)
    }

    @SuppressLint("MissingPermission")
    private fun fetchCoarseLocationOnce(result: MethodChannel.Result) {
        try {
            val lm = getSystemService(Context.LOCATION_SERVICE) as? LocationManager
            if (lm == null) {
                result.success(null)
                return
            }
            // Prefer freshest cached coarse location (< 2 hours old) for instant zero-battery response.
            val providers = mutableListOf<String>()
            if (Build.VERSION.SDK_INT >= 31 && lm.allProviders.contains(LocationManager.FUSED_PROVIDER)) {
                providers.add(LocationManager.FUSED_PROVIDER)
            }
            providers.add(LocationManager.NETWORK_PROVIDER)
            providers.add(LocationManager.PASSIVE_PROVIDER)
            providers.add(LocationManager.GPS_PROVIDER)

            var best: Location? = null
            for (p in providers) {
                val loc = try {
                    lm.getLastKnownLocation(p)
                } catch (_: Exception) {
                    null
                }
                if (loc != null && (best == null || loc.time > best.time)) {
                    best = loc
                }
            }
            val nowMs = System.currentTimeMillis()
            if (best != null && (nowMs - best.time) < 2L * 60L * 60L * 1000L) {
                result.success(mapOf("lat" to best.latitude, "lon" to best.longitude))
                return
            }
            if (Build.VERSION.SDK_INT >= 30) {
                val activeProvider = when {
                    Build.VERSION.SDK_INT >= 31 && lm.isProviderEnabled(LocationManager.FUSED_PROVIDER) ->
                        LocationManager.FUSED_PROVIDER
                    lm.isProviderEnabled(LocationManager.NETWORK_PROVIDER) ->
                        LocationManager.NETWORK_PROVIDER
                    lm.isProviderEnabled(LocationManager.GPS_PROVIDER) ->
                        LocationManager.GPS_PROVIDER
                    else -> null
                }
                if (activeProvider != null) {
                    var replied = false
                    val cancelSignal = CancellationSignal()
                    val handler = Handler(Looper.getMainLooper())
                    val fallback = best
                    val timeout = Runnable {
                        if (!replied) {
                            replied = true
                            cancelSignal.cancel()
                            if (fallback != null) {
                                result.success(mapOf("lat" to fallback.latitude, "lon" to fallback.longitude))
                            } else {
                                result.success(null)
                            }
                        }
                    }
                    handler.postDelayed(timeout, 4000L)
                    lm.getCurrentLocation(activeProvider, cancelSignal, mainExecutor) { loc ->
                        if (!replied) {
                            replied = true
                            handler.removeCallbacks(timeout)
                            val chosen = loc ?: fallback
                            if (chosen != null) {
                                result.success(mapOf("lat" to chosen.latitude, "lon" to chosen.longitude))
                            } else {
                                result.success(null)
                            }
                        }
                    }
                    return
                }
            }
            if (best != null) {
                result.success(mapOf("lat" to best.latitude, "lon" to best.longitude))
            } else {
                result.success(null)
            }
        } catch (_: Exception) {
            result.success(null)
        }
    }

    override fun onRequestPermissionsResult(
        requestCode: Int,
        permissions: Array<out String>,
        grantResults: IntArray,
    ) {
        super.onRequestPermissionsResult(requestCode, permissions, grantResults)
        val granted = grantResults.isNotEmpty() && grantResults[0] == PackageManager.PERMISSION_GRANTED
        when (requestCode) {
            VoiceInput.MIC_PERMISSION_CODE -> voiceInput?.onMicPermissionResult(granted)
            notificationPermissionCode -> {
                pendingPermissionResult?.success(granted)
                pendingPermissionResult = null
            }
            coarseLocationPermissionCode -> {
                val cb = pendingLocationResult
                pendingLocationResult = null
                if (cb != null) {
                    if (granted) {
                        fetchCoarseLocationOnce(cb)
                    } else {
                        cb.success(null)
                    }
                }
            }
        }
    }

    override fun onDestroy() {
        voiceInput?.destroy()
        voiceInput = null
        super.onDestroy()
    }
}
