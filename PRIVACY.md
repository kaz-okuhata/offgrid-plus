# Privacy Policy / プライバシーポリシー — Off-Grid+

**Last Updated / 最終更新日**: 2026-12-29

> **Language**: **English** | [日本語](#日本語プライバシーポリシー)

---

## English

**Off-Grid+** is an unofficial, open-source companion application for compatible Calibre D10 / Off-Grid Bluetooth Low Energy (BLE) watches. The developer does **not** operate any analytics, advertising, tracking, or user-account backend servers.

### 1. Data We Collect
- **None.** Off-Grid+ does not collect, store, sell, or transmit your personal information to the developer.

### 2. Data Stored Locally on Your Device & Optional OS Backup (Watch Passport Only)
All settings are stored strictly on your device:
- **App Preferences** (`UserDefaults` / `SharedPreferences`): display theme, language, chime toggle, last connected watch identifier, selected Tide resort spot (`moser_tide_spot_v1`), recent AI command history, and your optional `m1_user_id`. These are **never** included in cloud backups.
- **Optional BYOK AI API Key** (`iOS Keychain` / `Android Keystore`): encrypted on-device and write-only (never displayed again after saving, and **never** backed up to the cloud).
- **Watch Passport Travel Archive (`v1.2.2+`)**: Your Watch Passport trip log (city indices, travel dates, great-circle distances, and optional notes — **zero API keys, zero `m1_user_id`, zero GPS coordinates**) is automatically preserved across app reinstalls via your own OS account: **iCloud Key-Value Storage** on iOS (`NSUbiquitousKeyValueStore`) and **selective Google Auto Backup** on Android (whitelisting strictly `offgrid_travel_journal_backup.json` while excluding `SharedPreferences` and `Keystore`). You can also export or merge-restore your Watch Passport manually as a portable JSON file at any time. The developer cannot access your iCloud or Google backups.

### 3. Device Permissions Used
- **Bluetooth (`NSBluetoothAlwaysUsageDescription`)**: Used solely to communicate directly with your compatible watch over BLE GATT to read battery/device info and write alarms, GMT cities, RTC time, and display preferences.
- **Microphone & Speech Recognition (`NSMicrophoneUsageDescription`, `NSSpeechRecognitionUsageDescription`)**: Used solely when you tap the microphone button in the AI tab to transcribe your spoken watch command into text. Audio is never uploaded to the developer.
- **Optional Notifications (Default OFF)**: Requested **only** if you enable *Timezone Change Alert* or *Also Notify on This Phone (Quick Alarm)* in Settings. Timezone alerts show a local notice when the phone's timezone differs from the watch Home city while the app is not on screen. On Android this uses the OS timezone-change broadcast and does not use location. Quick Alarm alerts fire on the phone at the Alarm 2 ring time. On Android this also uses the exact-alarm capability so the notice can arrive at that ring time.
- **Optional Location — Significant Location Changes (iOS) & Nearest-Coast Tide Match (iOS & Android, Default OFF)**: On iOS, *Timezone Change Alert* (OFF by default) uses low-power cell-tower handover wake triggers (`SignificantLocationChanges`) after flights so the app can compare your iPhone's OS timezone against your watch's GMT Home City and show a local notification. Additionally, on iOS (only when location is already authorized; never prompts) and Android (only when you opt in to approximate `ACCESS_COARSE_LOCATION`), the Maréographe Tide card in `Auto` mode performs a single in-memory coarse (~1–3 km) check solely to match the nearest curated coastal spot within 250 km. Coordinates are **never** stored, logged, or transmitted off your device.

### 4. Optional Third-Party AI Services (BYOK)
- By default, Off-Grid+ operates **100% offline** using its built-in local parser.
- If you voluntarily configure an AI provider (**OpenAI**, **Google Gemini**, **Anthropic Claude**, or a **Custom** endpoint) with your own API key in Settings, only the command text you submit (along with current time and active city name) is sent directly from your device to your chosen AI provider to parse watch commands. Each provider's own privacy policy applies to those requests.

### 5. Optional In-App Tip Jar (iOS App Store Only)
- All features of Off-Grid+ are 100% free with no ads or subscriptions.
- If you choose to send an optional tip on **iOS**, payment processing is handled entirely by Apple through the App Store (StoreKit 2). The developer never receives your payment details, billing address, or Apple ID.
- The **Android** and **Web** editions contain no in-app billing SDK and are 100% non-monetized (optional community support is available externally via GitHub Sponsors).

### 6. Unofficial Disclaimer
Off-Grid+ is an independent personal project and is not affiliated with, endorsed by, or sponsored by any watch manufacturer. Provided "AS IS" under the [AGPL-3.0 License](./LICENSE) (commercial dual-licensing available upon inquiry).

### 7. Contact
For questions or issues, please open an issue on the GitHub repository:
`https://github.com/kaz-okuhata/offgrid-plus/issues`

---

## 日本語（プライバシーポリシー）

**Off-Grid+** は、互換性のある Calibre D10 / Off-Grid Bluetooth Low Energy（BLE）時計向けの非公式オープンソース・コンパニオンアプリです。開発者は、解析・広告・トラッキング・ユーザーアカウント管理用の外部サーバーを**一切運用していません**。

### 1. 開発者が収集する情報
- **ありません。** Off-Grid+ はユーザーの個人情報を開発者側へ収集・保存・送信・第三者提供しません。

### 2. 端末内に保存されるデータ & OS 自動バックアップ（Watch Passport のみ）
設定データおよび認証情報はすべてユーザーの端末内にのみ保存されます：
- **アプリ設定**（`UserDefaults` / `SharedPreferences`）：フュメテーマ、表示言語、完了音設定、前回接続した時計の識別子、手動選択した潮汐リゾートスポット（`moser_tide_spot_v1`）、AI 操作履歴、任意設定の `m1_user_id`。これらはクラウドバックアップの**対象外**です。
- **任意の BYOK AI API キー**（`iOS Keychain` / `Android Keystore`）：端末内で暗号化保存され、設定後は画面から再表示できない Write-Only 方式で管理されます（クラウドバックアップの**対象外**）。
- **Watch Passport 旅の記録（`v1.2.2+`）**：アプリ再インストール時にも旅の記録を失わないよう、Watch Passport のデータ（都市番号・日付・大圏距離・任意メモのみ。**API キー・`m1_user_id`・GPS 座標は一切含みません**）に限って、ユーザーご自身の OS アカウント（iOS：**iCloud Key-Value Storage**、Android：専用ファイル `offgrid_travel_journal_backup.json` のみを対象とし `SharedPreferences` や `Keystore` を除外する **選択的 Google Auto Backup**）へ自動保存されます。また、端末間で移行できる手動 JSON 書き出し・マージ復元にも対応しています。開発者がユーザーの iCloud や Google バックアップへアクセスすることは一切できません。

### 3. 使用する端末権限
- **Bluetooth**：互換時計と BLE GATT で直接通信し、バッテリー・端末情報の読み取り、アラーム・GMT 都市・内部時刻（RTC）・表示設定の書き込みを行うためのみに使用します。
- **マイクおよび音声認識**：AI タブでマイクボタンを押した際、話しかけた時計操作コマンドを文字起こしするためのみに使用します。音声データが開発者へ送信されることはありません。
- **任意の通知（デフォルト OFF）**：設定画面で **「タイムゾーン変更を通知」** または **「端末にも通知（クイックアラーム）」** を ON にした場合のみ許可を求めます。タイムゾーン変更の通知は、アプリが前面にないとき、端末のタイムゾーンと時計のホーム都市が違うことを知らせます。Android は OS のタイムゾーン変更を使い、位置情報は使いません。クイックアラームの通知は、Alarm 2 の鳴動時刻に端末へ出します。Android ではその時刻に届けるため、正確なアラームの権限も使います。
- **任意の位置情報（大幅な位置変化［iOS］・最寄り海岸照合［iOS / Android］・デフォルト OFF）**：iOS で **「タイムゾーン変更を通知」**（デフォルト OFF）を ON にした場合のみ、フライト着陸後の携帯基地局切替（`SignificantLocationChanges`）を低消費電力トリガーとして使い、iPhone の OS タイムゾーンと時計のホーム都市の差を端末内で照合してローカル通知します。また、iOS（すでに位置情報が許可済みの場合のみ・自動ダイアログなし）および Android（概算位置情報 `ACCESS_COARSE_LOCATION` を任意許可した場合のみ）では、Maréographe 潮汐カードの `Auto` モードで 250 km 圏内の最寄り海岸スポットを自動選択するため、メモリ上で粗位置（約 1〜3 km 精度）を 1 回だけ照合します。緯度・経度などの位置座標は**一切保存・記録・外部送信しません**。

### 4. 任意の外部 AI サービス（BYOK）について
- 初期状態では **100% オフライン**（端末内ローカルパーサー）で動作します。
- ユーザーが設定画面で任意に AI プロバイダー（**OpenAI** / **Google Gemini** / **Anthropic Claude** / **Custom**）とご自身の API キーを設定した場合に限り、入力した指示テキスト（および現在時刻・アクティブ都市名）が端末から選択した AI プロバイダーへ直接送信されます。この通信には各 AI プロバイダーのプライバシーポリシーが適用されます。

### 5. 任意のアプリ内 Tip Jar（iOS App Store のみ）
- Off-Grid+ の全機能は完全無料・広告なし・サブスクリプションなしで利用できます。
- **iOS** アプリ内で任意のチップ（Tip Jar）を贈る場合、決済処理はすべて Apple（App Store / StoreKit 2）によって行われます。クレジットカード情報・請求先住所・Apple ID などの決済情報が開発者へ送信されることはありません。
- **Android 版**および **Web 版**はアプリ内課金 SDK を一切搭載しない完全非課金版です（任意のご支援は GitHub Sponsors から可能です）。

### 6. 非公式アプリに関する免責事項
本アプリは個人開発の非公式ソフトウェアであり、いかなる時計メーカーとも関係ありません。[AGPL-3.0 License](./LICENSE) に基づき無保証（AS IS）・自己責任にて提供されます（商用ライセンスは別途ご相談ください）。

### 7. お問い合わせ
ご質問・不具合報告は GitHub リポジトリの Issues までお願いいたします：
`https://github.com/kaz-okuhata/offgrid-plus/issues`
