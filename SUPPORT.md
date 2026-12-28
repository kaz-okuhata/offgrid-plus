# Support / サポート — Off-Grid+

> **Language / 言語**: **日本語** | [English](#english-support)

**Off-Grid+**（Calibre D10 / Off-Grid 互換の非公式 BLE コンパニオンアプリ）のサポートページです。  
初回セットアップ・よくある質問（FAQ）・プラットフォーム別機能差・不具合報告の方法をまとめています。

---

## クイック接続ガイド（初回 30 秒）

1. **純正の時計アプリを完全終了する**  
   Bluetooth LE（BLE）は 1対1 接続のため、純正アプリがバックグラウンドで開いていると `Off-Grid+` から時計を見つけられません。まずタスクキルしてください。
2. **基本はゲストモード（`m1_user_id = 0`）のまま接続**  
   時計が未紐付け状態（純正アプリ側で時計の登録を解除した状態）であれば、ID を調べずに **`0` のまま** すぐ接続できます。
3. **「時計を探す（BLE接続）」またはヘッダーの「タップで接続」を押して Bluetooth を許可**  
   一度接続すると時計を端末に記憶し、2回目以降はアプリを開くだけで静かに自動再接続します。

> **実機をお持ちでない場合 / 動作確認のみの場合**: 初回画面または **設定タブ →「デモモードで試す」** から仮想時計（`Calibre D10 (Demo)`）に接続し、すべての機能をそのまま体験できます。

---

## よくある質問（FAQ）

### 1. 初回セットアップ & Bluetooth 接続

#### Q1. 「時計が見つかりませんでした」と表示されます
- ① 純正の時計アプリがバックグラウンドで起動していないか確認し、完全に終了してください。
- ② 時計本体のプッシャーを 1 回押してスリープを解除してください。
- ③ スマホの Bluetooth が ON になっており、時計がすぐ近くにあるか確認してください。

#### Q2. 「Bluetooth をオンにしてください」と表示されます
- iPhone / Android 本体の Bluetooth がオフになっています。端末の設定から Bluetooth をオンにしてから、もう一度接続してください。

#### Q3. 認証エラー（`0xE1`）が出ます
- 時計本体が純正アプリのアカウント ID（`m1_user_id`）と紐付いた状態です。
- **おすすめ（ID 調査不要）**: 純正アプリ側で時計の登録を解除すれば、`Off-Grid+` の `m1_user_id = 0`（ゲスト）のまま単独で利用できます。
- **純正アプリと併用したい場合**: [README.md](./README.md) の手順で一度だけ `m1_user_id` を取得し、**設定タブ →「時計アカウント認証（端末内のみ保存）」** へ入力してください。

#### Q4. アプリを閉じるとすぐ「未接続」になります。不具合ですか？電池は減りませんか？
- **いいえ、時計のバッテリーを守るための正常な仕様です。**
- 常時 BLE 接続を維持せず、アプリを閉じている間は自然に切断して待機消費をゼロに抑えます。次回アプリを開くと、設定タブの **「起動時に自動接続」**（デフォルト ON）により記憶済みの時計へスキャンなしで静かに再接続します。

#### Q5. 別の時計へ切り替えたいときは？
- **設定タブ →「別の時計へ変更」** をタップすると、記憶している時計をリセットして新しくスキャンできます。近くに複数台ある場合は時計画面と同じ 4 桁コード（`#XXXX`）と電波距離順で表示されます。

---

### 2. クイックタイマー・アラーム & Dynamic Island

#### Q6. クイック Alarm 2 の「1回だけ」設定はどう動きますか？
- 指定時刻に 1 回だけ鳴動するように書き込み（`mask=0x00, enabled=1`）、鳴動時刻を過ぎた後の次回接続時にアプリ側で自動的に OFF へ戻します。パスタのタイマーやパワーナップなど、日常の単発タイマーとして安心してお使いいただけます。

#### Q7. 「+3分」を設定したのに、ちょうど 3:00 になりません。不具合ですか？
- **いいえ、不具合ではありません。時計本体の実際の鳴動タイミングに 1 秒もズレずに合わせるための仕様です。**
- 時計ハードウェア（Calibre D10）のアラームは **「時・分」単位のみ** で保存され、毎分ちょうど **`:00` 秒に鳴動** する仕組みです（秒単位のカウントダウンタイマー機能は時計本体にありません）。
- そのため Off-Grid+ では、待ち時間が指定分数に最も近くなるようセット時の秒を **四捨五入（`00〜29秒` は切り捨て／`30〜59秒` は `+1分` 繰り上げ）** し、誤差を常に **`±30秒以内`** に抑えています。
  - 例：`12:00:10` に `+3分` → 設定時刻 **`12:03:00`**（実際の待ち時間 **2分50秒**）
  - 例：`12:00:40` に `+3分` → 繰り上げで **`12:04:00`**（実際の待ち時間 **3分20秒**）
- iPhone の Dynamic Island やアプリ内のライブカウントダウンも、時計が実際に鳴る `:00` 秒（＋RTC ズレ補正）に完全同期しているため、`2:50` や `3:20` から始まります。

#### Q8. Alarms タブで「1回だけ」や「毎日」アラームを設定しても Dynamic Island が出ません
- Dynamic Island / ロック画面のライブカウントダウンは **タイマー用途専用**（Quick タブの `+N分 (1回だけ)`、音声「〇〇分後」、Golden Hour の `🔔 -15m`）で起動する仕様です。
- 時刻指定のワンタイムアラーム（例：翌朝 7:00）や繰り返しアラームは長時間先になることがあり、iOS Live Activity の 8 時間稼働上限や Dynamic Island の長時間占有を避けるため、時計本体とウィジェット表示のみとしています。

---

### 3. ウィジェット・音声コマンド & AI

#### Q9. ホーム画面ウィジェットのテーマ色や都市がすぐ切り替わりません（iOS）
- iOS のシステム仕様（WidgetKit の更新制限）により、短時間に連続して設定を変更した場合、ウィジェット側の反映が数十秒遅れることがあります。
- すぐに最新状態へ揃えたいときは、ウィジェット右上にある小さな **`↻`（再同期）ボタン** を 1 回タップしてください。即座に最新のテーマ・都市・接続状態へ更新されます。

#### Q10. API キーを設定しないと音声コマンドは使えませんか？
- **いいえ、API キー不要・完全無料・完全オフライン（0ms）で使えます。**
- インストール直後から 6 言語のオンデバイス解析で「15分後」「平日7時」「ロンドンをホーム」「時刻同期」「24時間表示」など日常のほぼすべての操作が可能です。
- OpenAI / Gemini / Claude などの **BYOK AI 設定は任意** で、「明日の朝 6時半にアラーム1をセットして、ロンドンをホームにして時刻も合わせて」のように複数操作を 1 文でまとめて頼みたい場合だけ設定してください。

#### Q11. BYOK AI の API キーは安全ですか？
- API キーは **iOS Keychain / Android Keystore に端末内暗号化保存** され、設定後は画面上から二度と閲覧できない Write-Only 設計です。開発者のサーバーへは一切送信されず、通信できないときは自動でオンデバイス音声解析へ切り替わります。

---

### 4. GMT・Watch Passport・潮汐（Maréographe）

#### Q12. 潮汐計（Maréographe）の開き方と、時計の 37 都市とは別に「27 の海辺リゾート」がある理由は？
- **開き方**：Quick タブ上部の **文字盤カードをタップ（または左右スワイプ）して 3D フリップ** すると、裏面の潮汐計（Maréographe）へ切り替わります。
- **27 リゾートを追加した理由**：Off-Grid（Calibre D10）本体に登録されている 37 都市は東京・バンコク・ロンドン・シャフハウゼンなどの **主要都市・内陸都市が中心** であり、プーケット・カオラック・沖縄・湘南・バリ・モルディブ・ボラボラといった **海辺のリゾートの潮汐には対応できないため** です。
- **独立選択**：潮汐カード上のスポットピルから、時計本体の GMT 都市設定を変えずに 4 地域 27 リゾート＋23 沿岸ウォッチ都市の潮汐を 100% オフラインで確認できます（例：時計は `BANGKOK` のまま、潮汐だけ `Phuket` や `Khao Lak` を表示）。

#### Q13. 潮汐の「GPS 最寄り海岸の自動選択（Auto）」はどうすれば有効になりますか？（iOS）
- デフォルトの **`自動（Auto）`** では、プライバシー保護のため **位置情報がすでに許可済みのときだけ** 3 km 精度の粗位置をメモリ上で 1 回照合し、250 km 圏内の最寄り海岸（全 50 スポット）を自動表示します（未許可の端末へ勝手に許可ダイアログを出すことはありません）。
- **有効にする方法**：**設定タブ →「タイムゾーン変更を通知」を ON** にする（または iPhone 本体の **「設定」アプリ → Off-Grid+ → 位置情報** を許可する）と、次回から自動で最寄り海岸に切り替わり `· GPS` が表示されます。位置座標は一切保存・送信しません。内陸（250 km 圏内に海がない場所）では誠実に「月の潮汐力（%）」を表示します。

#### Q14. Watch Passport（3D 地球儀）に旅が記録されない／誤操作の記録を消したいときは？
- **自動記録の条件**：実機に接続した状態で **Home 都市を切り替えたとき** に自動で旅と大圏距離が記録されます（仮想デモモードでの切替は記録されません）。
- **誤操作の自動取消＆手動編集**：10 分以内に元の都市へ戻した場合は誤操作とみなして自動で取り消されます。また Watch Passport 画面から **`＋ 旅を追加`** での手動登録や、各旅レコードの個別削除、3× 高解像度 PNG でのシェア（iOS / Android 両対応）も行えます。

#### Q15. 「タイムゾーン変更を通知」で位置情報の許可が出るのはなぜですか？（iOS）
- デフォルトは **OFF** です。ON にした場合のみ、アプリを閉じている状態でもフライト着陸後に新しいタイムゾーンを検知できるよう、連続 GPS を使わない低消費電力の基地局切替（`SignificantLocationChanges`）をトリガーとして使用します。Android 版は OS のタイムゾーン変更イベントのみを使うため位置情報権限は一切不要です。どちらの OS でも位置座標の保存・外部送信は一切行いません。

---

### 5. iOS / Android の機能差 & Tip Jar（返金）

#### Q16. iOS 版と Android 版に違いはありますか？
- アプリ内の主要機能（BLE 接続・自動再接続・クイックタイマー・6言語オフライン音声 & BYOK AI・24時間ワールドタイムスクラバー & Sweet Spot・Golden/Blue Hour・潮汐 27 リゾート・3D Watch Passport・クロノメーター精度ログ）は **iOS / Android 共通** です。OS 固有のシステム連携のみ以下の違いがあります：

| 機能 | iOS | Android |
| :--- | :---: | :---: |
| アプリ内全機能（BLE・音声・Observatory・27 リゾート潮汐・Watch Passport 共有） | ✅ | ✅ |
| Dynamic Island & ロック画面 Live Activity | ✅ | —（アプリ内カウントダウン＋端末通知） |
| ホーム／ロック画面ウィジェット（`↻` 再同期付き） | ✅ | — |
| 潮汐 Auto の GPS 最寄り海岸自動選択 | ✅（任意許可時） | —（都市連動または手動 27 リゾート選択） |
| アプリ内 Tip Jar（任意の応援チップ） | ✅（StoreKit 2） | —（完全非課金・Billing 非搭載） |

#### Q17. Tip Jar（開発者応援）を使わなくても全機能使えますか？返金方法は？
- はい、**課金なしで全機能が 100% 無料・広告なし**でご利用いただけます。
- アプリ内 Tip Jar は **iPhone（App Store / StoreKit 2）のみの任意チップ** です（Android 版・Web 版は完全非課金であり、アプリ内課金機能自体を搭載していません。任意のご支援は GitHub Sponsors から可能です）。
- iPhone で誤って購入された場合などの返金手続きは、Apple の公式窓口 [reportaproblem.apple.com](https://reportaproblem.apple.com/) から申請してください（決済はすべて Apple が管理しています）。

---

## お問い合わせ・不具合報告

ご質問・ご要望・不具合のご報告は、GitHub Issues よりお知らせください：
- **GitHub Issues**: https://github.com/kaz-okuhata/offgrid-plus/issues
- **プライバシーポリシー**: [PRIVACY.md](./PRIVACY.md)
- **ライセンス / 免責事項**: [AGPL-3.0 License](./LICENSE)（個人利用・OSS は無料／商用ライセンスは別途相談・無保証）

---

## English Support

Welcome to the support page for **Off-Grid+** (Unofficial Calibre D10 / Off-Grid BLE Companion App).  
Here you will find a quick setup guide, answers to common questions, platform differences, and how to report issues.

### Quick 30-Second Setup
1. **Force-quit the official watch app** in the background (BLE allows only one active connection at a time).
2. **Use Guest Mode (`m1_user_id = 0`) by default**: If your watch is unbound from the official app, `0` works immediately with zero ID lookup.
3. **Tap "Find Watch (BLE)" (or "Tap to Connect" in the header) and allow Bluetooth**: Once connected, your watch is remembered locally and reconnects silently on launch.

> **No physical watch nearby?** Tap **Try Demo Mode** on the welcome sheet or under **Settings** to explore every feature using the virtual `Calibre D10 (Demo)` watch.

---

### Frequently Asked Questions (FAQ)

#### 1. Setup & Bluetooth Connection

- **Q1. "No Watch Found"**: ① Force-quit the official watch app in the background, ② press the watch pusher once to wake it up, and ③ ensure Bluetooth is ON and the watch is close to your phone.
- **Q2. "Turn on Bluetooth"**: Phone Bluetooth is turned off. Enable Bluetooth in your phone's Settings and try again.
- **Q3. Account ID Mismatch (`0xE1`)**: The watch is still bound to an official app account ID. Either unpair the watch in the official app to use Guest Mode (`0`), or extract your `m1_user_id` (see [README.en.md](./README.en.md)) and enter it under **Settings → Watch Account ID (Local Only)**.
- **Q4. Why does the app disconnect when I close it? Does it drain watch battery?**: **This is intentional to protect your watch's battery.** Off-Grid+ never holds a permanent background BLE link; it disconnects cleanly when idle and silently reconnects whenever you open the app via **Settings → Auto-Connect on Launch** (ON by default).
- **Q5. Switching Watches**: Tap **Settings → Switch Watch** to forget the remembered watch and scan again (multi-watch pickers show `#XXXX` codes sorted by signal proximity).

#### 2. Quick Timer, Alarms & Dynamic Island

- **Q6. How does One-Shot ("Once") Quick Alarm 2 work?**: It writes `mask=0x00, enabled=1` so the watch rings once at the scheduled minute, and automatically switches Alarm 2 OFF on your next reconnect after expiration.
- **Q7. Why doesn't "+3 min" start at exactly `3:00`? Is this a bug?**: **No—this aligns the countdown to the exact second your watch rings.** The Calibre D10 watch stores alarms at hour/minute resolution only and always chimes at `:00` seconds (no hardware second-level timer). Off-Grid+ rounds current seconds to the nearest minute (`00–29s` rounds down; `30–59s` rounds up `+1 min`), keeping the actual wait within **±30 seconds** (`2m 31s – 3m 30s` for `+3m`). Example: setting `+3m` at `12:00:10` schedules `12:03:00` (2m 50s wait); at `12:00:40` it schedules `12:04:00` (3m 20s wait). Dynamic Island and the in-app Live Countdown Card track that exact `:00`-second watch ring time.
- **Q8. Why doesn't Dynamic Island appear for exact-time "Once" or repeating alarms from the Alarms tab?**: Dynamic Island and Lock Screen Live Activities are reserved for **timer workflows** (Quick `+N min Once`, voice `"in N min"`, and Golden Hour `🔔 -15m`). Clock-time alarms (e.g. tomorrow at 7:00 AM) can be many hours away and would hit iOS's 8-hour Live Activity cap or occupy Dynamic Island all night, so they stay cleanly on the watch and widgets.

#### 3. Widgets, Voice & AI

- **Q9. My Home Screen widget didn't update its theme or city immediately (iOS)**: Due to iOS WidgetKit (`chronod`) rate-limiting on rapid back-to-back updates, changes may wait 15–60 seconds. Tap the small **`↻` refresh button** in the top-right corner of the widget to sync the latest theme, city, and connection status instantly.
- **Q10. Do I need an AI API key to use Voice Commands?**: **No—Voice works 100% offline, free, and at 0ms latency out of the box** across 6 languages (timers, alarms, 37 GMT cities, RTC sync, 24H/DST). Optional BYOK AI (OpenAI / Gemini / Claude) is only needed if you want multi-step conversational prompts in a single sentence.
- **Q11. Is my BYOK AI API key safe?**: Yes. It is stored encrypted in iOS Keychain / Android Keystore (write-only; never revealed again) and sent directly from your device to your chosen AI provider—never through any developer server, with automatic offline fallback.

#### 4. GMT, Watch Passport & Lunar Tide (Maréographe)

- **Q12. How do I open the Tide card, and why are there 27 beach resorts in addition to the watch's 37 GMT cities?**: Tap the dial card at the top of the **Quick** tab to flip it in 3D to the **Maréographe**. Because the 37 GMT cities built into a Calibre D10 watch cover major business & inland hubs (Tokyo, Bangkok, London, Schaffhausen) rather than beach destinations like Phuket, Khao Lak, Okinawa, Shonan, Bali, Maldives, or Bora Bora, Off-Grid+ provides **27 curated resorts across 4 regions** that you can select independently from the Tide pill without changing your watch's GMT city.
- **Q13. How do I enable Auto Nearest-Coast GPS on the Tide card? (iOS)**: In default **Auto** mode, Off-Grid+ respects privacy by **never showing an unsolicited permission prompt**—it only performs a single in-memory coarse (~3 km) match against 50 coasts (within 250 km) when location is **already authorized**. To enable it, turn on **Settings → Timezone Change Alert** or grant location access under iOS **Settings → Off-Grid+ → Location**. Zero coordinates are ever stored or transmitted, and inland locations honestly display Lunar Tidal Force %.
- **Q14. Why didn't a trip log to my 3D Watch Passport, or how do I remove an accidental entry?**: Trips auto-log only when switching your **Home city while connected to a real watch** (Demo Mode is excluded, and switching back within 10 minutes automatically undoes an accidental tap). You can also add trips manually (`+ Add Trip`), delete individual entries, and export 3× PNG keepsake cards on both iOS and Android.
- **Q15. Why does "Timezone Change Alert" ask for location permission on iOS?**: It is **OFF by default**. When opted in on iOS, it uses low-power cellular-tower handovers (`SignificantLocationChanges`, zero continuous GPS) solely to wake after a flight and compare your phone's timezone with your watch Home city. Android listens only to the OS timezone-change broadcast with zero location permissions. Neither OS stores or transmits coordinates.

#### 5. Platform Differences & Tip Jar

- **Q16. What differs between iOS and Android?**: Every core in-app feature (BLE, Silent Auto-Connect, Quick Timer, 6-language Offline Voice & BYOK AI, 24h World Time Scrubber & Sweet Spot, Golden/Blue Hour, 27-Resort Tides, 3D Watch Passport PNG share, Chronometer Log) is **identical on iOS and Android**. Only OS-specific surfaces differ:

| Feature | iOS | Android |
| :--- | :---: | :---: |
| All core in-app features (BLE, Voice, Observatory, 27-Resort Tides, Watch Passport PNG share) | ✅ | ✅ |
| Dynamic Island & Lock Screen Live Activity | ✅ | — (in-app countdown + phone notification) |
| Home & Lock Screen Widgets (with `↻` sync) | ✅ | — |
| Opt-in Nearest-Coast GPS Auto-Tide | ✅ (when authorized) | — (city-linked or manual 27-resort picker) |
| Optional In-App Tip Jar | ✅ (StoreKit 2) | — (100% non-monetized, zero Billing SDK) |
- **Q17. Tip Jar & Refunds**: Every feature of Off-Grid+ is **100% free** with no ads or subscriptions. The optional in-app Tip Jar is available on **iOS (App Store / StoreKit 2) only** (Android and Web editions contain no in-app billing; optional community support is available via GitHub Sponsors). Because Apple processes all iOS payments, refund requests go directly through [reportaproblem.apple.com](https://reportaproblem.apple.com/).

### Contact & Links
- **Report an Issue / Ask a Question**: https://github.com/kaz-okuhata/offgrid-plus/issues
- **Privacy Policy**: [PRIVACY.md](./PRIVACY.md)
- **License / Disclaimer**: [AGPL-3.0 License](./LICENSE) (Free open-source for personal use; commercial dual-licensing available; provided AS IS)
