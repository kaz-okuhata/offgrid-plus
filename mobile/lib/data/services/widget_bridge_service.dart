import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import '../../domain/models/watch_models.dart';

enum WidgetDeepLinkKind { voice, quick, gmt, connect }

class WidgetDeepLinkAction {
  const WidgetDeepLinkAction({
    required this.kind,
    this.quickMinutes,
    this.presetLabel,
  });

  final WidgetDeepLinkKind kind;
  final int? quickMinutes;
  final String? presetLabel;

  static WidgetDeepLinkAction? parse(String? raw) {
    if (raw == null || raw.isEmpty) return null;
    final uri = Uri.tryParse(raw.trim());
    if (uri == null || uri.scheme.toLowerCase() != 'offgridplus') return null;
    final host = uri.host.toLowerCase();
    if (host == 'voice') {
      return const WidgetDeepLinkAction(kind: WidgetDeepLinkKind.voice);
    }
    if (host == 'connect') {
      return const WidgetDeepLinkAction(kind: WidgetDeepLinkKind.connect);
    }
    if (host == 'gmt') {
      return const WidgetDeepLinkAction(kind: WidgetDeepLinkKind.gmt);
    }
    if (host == 'quick') {
      final minStr = uri.queryParameters['minutes'];
      final parsed = minStr != null ? int.tryParse(minStr) : null;
      final clamped = (parsed != null && parsed >= 1 && parsed <= 120) ? parsed : null;
      final rawLabel = uri.queryParameters['label']?.trim();
      final label = (rawLabel != null && rawLabel.isNotEmpty)
          ? rawLabel.substring(0, rawLabel.length.clamp(0, 16))
          : null;
      return WidgetDeepLinkAction(
        kind: WidgetDeepLinkKind.quick,
        quickMinutes: clamped,
        presetLabel: label,
      );
    }
    return null;
  }
}

class WidgetBridgeService {
  WidgetBridgeService({MethodChannel? channel})
      : _channel = channel ?? const MethodChannel('offgrid/widget');

  final MethodChannel _channel;
  bool _initialized = false;

  bool get _isIos => !kIsWeb && defaultTargetPlatform == TargetPlatform.iOS;
  bool get _isAndroid => !kIsWeb && defaultTargetPlatform == TargetPlatform.android;
  bool get _isSupported => _isIos;
  bool get _canNotify => _isIos || _isAndroid;

  Future<void> initialize({
    required void Function(WidgetDeepLinkAction action) onAction,
    void Function(MoserFumeTheme theme)? onThemeSynced,
    void Function(String payload)? onTravelJournalCloudUpdated,
  }) async {
    if (!_isSupported || _initialized) return;
    _initialized = true;
    _channel.setMethodCallHandler((call) async {
      if (call.method == 'onDeepLink') {
        final action = WidgetDeepLinkAction.parse(call.arguments?.toString());
        if (action != null) onAction(action);
      } else if (call.method == 'onSyncedTheme' && onThemeSynced != null) {
        final id = call.arguments?.toString();
        if (id != null && id.isNotEmpty) {
          onThemeSynced(MoserFumeTheme.fromId(id));
        }
      } else if (call.method == 'onTravelJournalCloudUpdated' &&
          onTravelJournalCloudUpdated != null) {
        final payload = call.arguments?.toString();
        if (payload != null && payload.isNotEmpty) {
          onTravelJournalCloudUpdated(payload);
        }
      }
    });
    try {
      final pending = await _channel.invokeMethod<String>('consumePendingDeepLink');
      final action = WidgetDeepLinkAction.parse(pending);
      if (action != null) onAction(action);
    } on MissingPluginException {
      // Ignored in tests or non-iOS environments.
    } catch (_) {}
  }

  Future<MoserFumeTheme?> getSyncedTheme() async {
    if (!_isSupported) return null;
    try {
      final id = await _channel.invokeMethod<String>('getSyncedTheme');
      if (id != null && id.isNotEmpty) return MoserFumeTheme.fromId(id);
    } on MissingPluginException {
      // Ignored in tests.
    } catch (_) {}
    return null;
  }

  Future<bool> openExternalUrl(String url) async {
    if (!_isAndroid || !url.startsWith('https://')) return false;
    try {
      final ok = await _channel.invokeMethod<bool>('openExternalUrl', {'url': url});
      return ok ?? false;
    } on MissingPluginException {
      return false;
    } catch (_) {
      return false;
    }
  }

  /// Returns an in-memory coarse coordinate on iOS / Android when Location permission
  /// is granted (never stores coordinates; only prompts when [requestIfNeeded] is true).
  Future<({double lat, double lon})?> getCoarseLocationIfAuthorized({
    bool requestIfNeeded = false,
  }) async {
    if (!_canNotify) return null;
    try {
      final res = await _channel.invokeMapMethod<String, dynamic>(
        'getCoarseLocation',
        {'requestIfNeeded': requestIfNeeded},
      );
      if (res == null) return null;
      final lat = (res['lat'] as num?)?.toDouble();
      final lon = (res['lon'] as num?)?.toDouble();
      if (lat == null || lon == null) return null;
      return (lat: lat, lon: lon);
    } on MissingPluginException {
      return null;
    } catch (_) {
      return null;
    }
  }

  Future<void> syncSnapshot({
    required MoserFumeTheme theme,
    required GmtCity activeCity,
    required List<AlarmItem> alarms,
    required bool isConnected,
    required bool isDemoMode,
    required bool aiConfigured,
    bool isDst = true,
    int? batteryPercent,
    int? quickOnceTargetEpochSec,
    String? quickOnceLabel,
    bool forceReload = false,
  }) async {
    if (!_isSupported && !_isAndroid) return;
    final summary = _summarizeNextAlarm(alarms, quickOnceTargetEpochSec, quickOnceLabel);
    try {
      await _channel.invokeMethod('syncSnapshot', {
        'theme': theme.id,
        'activeCityName': activeCity.name,
        'activeCityTz': activeCity.tzName,
        'activeCityOffset': activeCity.utcOffsetLabel(dstEnabled: isDst),
        'nextAlarmLabel': summary.label,
        'nextAlarmTime': summary.timeText,
        'nextAlarmEnabled': summary.enabled,
        'quickOnceTargetEpoch': quickOnceTargetEpochSec,
        'quickOnceLabel': quickOnceLabel,
        'batteryPercent': batteryPercent,
        'isConnected': isConnected,
        'isDemoMode': isDemoMode,
        'aiConfigured': aiConfigured,
        'forceReload': forceReload,
      });
    } on MissingPluginException {
      // Ignored in tests.
    } catch (_) {}
  }

  Future<void> startLiveActivity({
    required DateTime targetDate,
    required MoserFumeTheme theme,
    required GmtCity activeCity,
    required String alarmTimeText,
    required int minutesSet,
    String? presetLabel,
  }) async {
    if (!_isSupported) return;
    try {
      await _channel.invokeMethod('startLiveActivity', {
        'startEpochMs': DateTime.now().millisecondsSinceEpoch,
        'targetEpochMs': targetDate.millisecondsSinceEpoch,
        'theme': theme.id,
        'cityLabel': activeCity.name,
        'cityTz': activeCity.tzName,
        'alarmTimeText': alarmTimeText,
        'minutesSet': minutesSet,
        'presetLabel': presetLabel,
      });
    } on MissingPluginException {
      // Ignored in tests.
    } catch (_) {}
  }

  Future<void> endLiveActivity() async {
    if (!_isSupported) return;
    try {
      await _channel.invokeMethod('endLiveActivity');
    } on MissingPluginException {
      // Ignored in tests.
    } catch (_) {}
  }

  Future<bool> requestNotificationPermission() async {
    if (!_canNotify) return false;
    try {
      final granted = await _channel.invokeMethod<bool>('requestNotificationPermission');
      return granted ?? false;
    } on MissingPluginException {
      return false;
    } catch (_) {
      return false;
    }
  }

  Future<void> scheduleQuickAlarmNotification({
    required DateTime targetDate,
    required String title,
    required String body,
  }) async {
    if (!_canNotify) return;
    try {
      await _channel.invokeMethod('scheduleQuickAlarmNotification', {
        'targetEpochMs': targetDate.millisecondsSinceEpoch,
        'title': title,
        'body': body,
      });
    } on MissingPluginException {
      // Ignored in tests.
    } catch (_) {}
  }

  Future<void> cancelQuickAlarmNotification() async {
    if (!_canNotify) return;
    try {
      await _channel.invokeMethod('cancelQuickAlarmNotification');
    } on MissingPluginException {
      // Ignored in tests.
    } catch (_) {}
  }

  Future<void> setTravelNotifyConfig({
    required bool enabled,
    required String langCode,
  }) async {
    if (!_canNotify) return;
    try {
      await _channel.invokeMethod('setTravelNotifyConfig', {
        'enabled': enabled,
        'lang': langCode,
      });
    } on MissingPluginException {
      // Ignored in tests.
    } catch (_) {}
  }

  Future<bool> shareImageBytes({
    required Uint8List bytes,
    required String filename,
  }) async {
    if (!_isSupported && !_isAndroid) return false;
    try {
      final ok = await _channel.invokeMethod<bool>('shareImage', {
        'bytes': bytes,
        'filename': filename,
      });
      return ok ?? false;
    } on MissingPluginException {
      return false;
    } catch (_) {
      return false;
    }
  }

  /// Loads the Watch Passport JSON payload from OS-managed backup storage:
  /// - iOS: iCloud Key-Value Store (`NSUbiquitousKeyValueStore`)
  /// - Android: dedicated Auto Backup file (`files/offgrid_travel_journal_backup.json`)
  /// Contains ONLY Watch Passport trips (zero API keys, zero `m1_user_id`, zero coordinates).
  Future<String?> loadTravelJournalCloudBackup() async {
    if (!_canNotify) return null;
    try {
      final raw = await _channel.invokeMethod<String>('loadTravelJournalCloudBackup');
      return (raw != null && raw.isNotEmpty) ? raw : null;
    } on MissingPluginException {
      return null;
    } catch (_) {
      return null;
    }
  }

  /// Saves the Watch Passport JSON payload to OS-managed backup storage (iCloud KVS / Android Auto Backup).
  Future<bool> saveTravelJournalCloudBackup(String jsonPayload) async {
    if (!_canNotify) return false;
    try {
      final ok = await _channel.invokeMethod<bool>('saveTravelJournalCloudBackup', {
        'payload': jsonPayload,
      });
      return ok ?? false;
    } on MissingPluginException {
      return false;
    } catch (_) {
      return false;
    }
  }

  /// Exports a Watch Passport JSON backup file via native OS share/save sheet (Files / iCloud Drive / SAF).
  Future<bool> exportTravelJournalFile({
    required String jsonPayload,
    required String filename,
  }) async {
    if (!_canNotify) return false;
    try {
      final ok = await _channel.invokeMethod<bool>('exportTravelJournalFile', {
        'payload': jsonPayload,
        'filename': filename,
      });
      return ok ?? false;
    } on MissingPluginException {
      return false;
    } catch (_) {
      return false;
    }
  }

  /// Prompts the user to pick a Watch Passport JSON backup file via native document picker (iOS / Android SAF).
  Future<String?> importTravelJournalFile() async {
    if (!_canNotify) return null;
    try {
      return await _channel.invokeMethod<String>('importTravelJournalFile');
    } on MissingPluginException {
      return null;
    } catch (_) {
      return null;
    }
  }

  static ({String label, String timeText, bool enabled}) _summarizeNextAlarm(
    List<AlarmItem> alarms,
    int? quickOnceTargetEpochSec,
    String? quickOnceLabel,
  ) {
    final a2 = alarms.where((a) => a.slot == 2 && a.enabled).firstOrNull;
    if (a2 == null) {
      return (label: 'QUICK ALARM 2', timeText: '--:--', enabled: false);
    }
    if (quickOnceTargetEpochSec != null &&
        quickOnceTargetEpochSec * 1000 > DateTime.now().millisecondsSinceEpoch) {
      final tag = (quickOnceLabel != null && quickOnceLabel.isNotEmpty)
          ? quickOnceLabel.toUpperCase()
          : 'ONCE';
      return (label: 'ALARM 2 · $tag', timeText: a2.formattedTime, enabled: true);
    }
    final modeTag = a2.repeatMask == 0x00 ? ' · ONCE' : '';
    return (
      label: 'ALARM 2$modeTag',
      timeText: a2.formattedTime,
      enabled: true,
    );
  }
}
