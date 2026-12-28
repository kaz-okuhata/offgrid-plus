# Off-Grid+ · App Store & Community Launch Kit (`v1.2.0`)

Ready-to-use copy, 8-slide screenshot storyboard, 26-second product tour, and launch posts for App Store Connect and watch collector communities.

---

## 1. App Store Connect Metadata (`v1.2.0`)

### English (`en-US` · Primary)
- **App Name**: `Off-Grid+`
- **Subtitle** (max 30 chars): `Calibre D10 Watch Companion`
- **Category**: Utilities (Secondary: Lifestyle)
- **Promotional Text** (161/170 chars):
  > New in v1.2.0: 24h World Time Scrubber & Sweet Spot, Golden/Blue Hour color-temperature sky with -15m watch alarm, 3D Lunar Tide flip, and 1:1 Fumé Dial widgets.
- **Keywords** (100/100 chars):
  > watch,calibre,d10,offgrid,worldtime,goldenhour,tide,passport,widget,dynamicisland,moon,alarm,gmt,ble
- **Marketing URL**: `https://kaz-okuhata.github.io/offgrid-plus/`
- **Support URL**: `https://github.com/kaz-okuhata/offgrid-plus/blob/main/SUPPORT.md`
- **Privacy Policy URL**: `https://github.com/kaz-okuhata/offgrid-plus/blob/main/PRIVACY.md`

### Japanese (`ja`)
- **App Name**: `Off-Grid+`
- **Subtitle** (30文字以内): `Calibre D10 互換時計コンパニオン`
- **Promotional Text** (94/170 chars):
  > v1.2.0新登場：24時間タイムスクラバー＆Sweet Spot、色温度太陽弧・Golden/Blue Hour＆-15分時計アラーム、3Dフリップ潮汐計、実機1:1文字盤ウィジェット。
- **Keywords** (90/100 chars):
  > 腕時計,時計,ワールドタイム,ゴールデンアワー,潮汐,タイド,パスポート,ウィジェット,ライブアクティビティ,月齢,天文,タイマー,アラーム,GMT,Bluetooth,オフライン

### App Store Review Notes (Reviewer Demo Instructions)
> Off-Grid+ is an independent, unofficial BLE companion for Calibre D10 compatible watches.
> Because physical watch hardware may not be available during review, a built-in **Virtual Watch Demo Mode (`Calibre D10 (Demo)`)** is included:
> 1. Launch the app and tap **"Try Demo Mode"** on the first-launch sheet (or open **Settings → Try Demo Mode**).
> 2. All 5 tabs (Quick one-shot timer gauge + Dynamic Island / Live Activity + Solar Horizon & Antique Moon Face + 3D Watch Passport Globe + Chronometer Drift & Power Reserve Log, Pure Voice-First commands, Alarms 1 & 2, 37-City GMT, Settings & Device Info) operate live against the virtual watch without Bluetooth hardware.
> 3. **Background Location (`UIBackgroundModes: location`)**: Strictly **OFF by default** and opt-in under **Settings → Travel & Alerts → Arrival Timezone Alert**. When enabled by the user, iOS uses only low-power `SignificantLocationChanges` (cellular-tower region changes, zero continuous GPS) solely to detect flight arrivals in a new time zone and send a local notification suggesting a one-tap Home city switch. Zero coordinates are stored, logged, or transmitted off-device.
> 4. Optional In-App Tip Jar (`offgrid_tip_coffee`, `offgrid_tip_lunch`, `offgrid_tip_patron`) is strictly voluntary; all features are 100% free with no ads or subscriptions.

---

## 2. App Store Screenshots (8-Slide Storyboard · 6.9" `1320×2868`)

Staged for App Store Connect (`en-US` & `ja`) and mirrored in [`docs/appstore-screenshots-v1.2.0/`](./appstore-screenshots-v1.2.0/):

| Slide | File | Focus | Headline (EN) | Headline (JA) |
| :---: | :--- | :--- | :--- | :--- |
| **01** | `01-dynamic-island.png` | **Dynamic Island & Linear Power Reserve + 1-Second Timer** | **Dynamic Island & 1-Second Timer.**<br>Horological gauge synced to watch :00s chime. | **1秒タイマーが Dynamic Island へ。**<br>21目盛り Linear Power Reserve で時計と完全同期 |
| **02** | `02-golden-hour-astronomy.png` | **Golden & Blue Hour · Photographer's Sky & Antique Moon** | **Golden & Blue Hour. Solar Arc & Moon.**<br>Color-temperature sky, sun angle & -15m watch alarm. | **Golden & Blue Hour・太陽弧＆月齢。**<br>色温度太陽弧・太陽高度/方位角＆-15分時計アラーム |
| **03** | `03-lunar-tide-flip.png` | **Maréographe — 3D Flip to Offline Lunar Tide** | **3D Flip to Lunar Tide.**<br>Offline M2/S2 tides, Spring/Neap cycles & coastal waves. | **3D フリップで月齢潮汐計へ。**<br>完全オフライン M2/S2 潮汐波＆大潮/小潮・内陸潮汐力 % |
| **04** | `04-world-observatory.png` | **World Time Observatory · 24h Scrubber & ±0s RTC Sync** | **24h Time Scrubber & ±0s RTC Sync.**<br>Business Sweet Spot, Destination Sky & whole-second sync. | **24時間タイムスクラバー & ±0秒同期。**<br>Sweet Spot・Destination Sky ＆ 12H/24H + Auto DST |
| **05** | `05-watch-passport.png` | **3D Horological Watch Passport Globe & 3× Share Cards** | **Watch Passport & 3D World Archive.**<br>10-year offline journey log, constellations & 3x share cards. | **3D ウォッチパスポート地球儀。**<br>旅の軌跡を10年保存・Fumé / Noir 3× 高解像度シェア |
| **06** | `06-widgets.png` | **Home & Lock Screen Widgets (1:1 Fumé Dial & Golden Hour)** | **Home & Lock Screen Widgets.**<br>1:1 syringe hands, Golden Hour arc, 1-tap Voice & ↻ sync. | **ホーム＆ロック画面ウィジェット（1:1 造形）。**<br>段差シリンジ針・Golden Hour アーク＆↻即時同期 |
| **07** | `07-voice-first.png` | **Pure Voice-First Stage (5-Ring Acoustic Ripple + BYOK AI)** | **Pure Voice-First. 100% Offline.**<br>6 languages at 0ms — or bring your own AI key. | **話すだけで完結。6言語 0ms オフライン。**<br>APIキー不要で即実行・好みの最新AIにも切替可能 |
| **08** | `08-themes-companion.png` | **3 Fumé Themes, Silent Auto-Connect & Chronometer Log** | **3 Fumé Themes. Zero Tracking.**<br>Auto-connect, chronometer log & built-in Demo Mode. | **3種フュメテーマ・自動接続＆精度ログ。**<br>完全無料・広告ゼロ・仮想時計デモモード内蔵 |

---

## 3. Watch Collector Community Launch Posts (26-Second Product Tour)

> **Ready-to-post 26s Product Tour Video (9:16 · 1080×1920 · 30fps · Chime Audio)**: [`docs/demo.mp4`](./demo.mp4) (also live at `https://kaz-okuhata.github.io/offgrid-plus/demo.mp4`)

### 26-Second Video Chapters
- `0:00–0:04`: Fumé dial + Solar Horizon Arc transitioning into a starry **ORION** night dome & smiling **Antique Moon Face**.
- `0:04–0:09`: Rotating **3D Watch Passport Globe** with solar twilight penumbra, great-circle arcs (Singapore → Schaffhausen → Tokyo), `48,200 km` (`1.2× AROUND THE EARTH`), 10-year archive & Fumé/Noir 3× PNG share.
- `0:09–0:13`: 36-tick Horological Gauge `+7m Once` → two-tone chime → **Dynamic Island** (`SCHAFFHAUSEN`) & Lock Screen **21-tick Linear Power Reserve** card (`10:17 AM`).
- `0:13–0:17`: **Smart Companion** — Silent Auto-Connect on launch, Flight Arrival banner (`Landed in Tokyo (UTC+9)?`), and dual **Chronometer Drift (`+0.12 s/day`) & Power Reserve (`88% · ~42d`)** sparklines.
- `0:17–0:22`: Pure **Voice-First Stage** (5-ring acoustic ripple) + **Home Widgets** cycling across **Cosmic Green → Fiery Red** with 1-tap Voice launch.
- `0:22–0:26`: End card — **Off-Grid+ v1.1.1 · Live on the App Store · 100% Free & Offline**.

### Reddit (`r/Watches`) / Watchuseek Post Template
> **Title:** I updated my free, 100% offline iOS & Android companion for Calibre D10 Off-Grid watches—now with a rotating 3D Watch Passport Globe, Silent Auto-Connect, and Chronometer Drift Telemetry
>
> **Body:**
> I love wearing fine Swiss horology every day, and I wanted a companion that respects both mechanical restraint and modern travel.
>
> **Off-Grid+ v1.1.1** is live on the App Store & Android (100% free, open-source AGPL-3.0, zero tracking):
> - **3D Horological Watch Passport Globe**: Every Home city switch logs an offline great-circle leg on a rotating, pinch-to-zoom 3D globe with live solar twilight, a 10-year 2,000-journey archive, and 3× PNG Fumé / Noir annual journey share cards.
> - **Silent Auto-Connect & Flight Arrival Alerts**: Reconnects quietly on launch with zero idle battery drain, and offers an opt-in low-power arrival prompt when you land in a new time zone (zero continuous GPS, zero stored coordinates).
> - **Chronometer Precision & Power Reserve Telemetry**: Local 30-day RTC drift sparklines (`s/day`) and estimated days of battery autonomy.
> - **Dynamic Island, Widgets & Offline Astronomy**: 21-tick Linear Power Reserve Live Activity, Home & Lock widgets across all 3 Fumé themes, 6 seasonal constellations, 4-expression Antique Moon Face, and 6-language 0ms offline Voice Control.
> - **Built-in Virtual Demo Mode**: Explore the entire app—including the 3D Watch Passport—immediately without watch hardware.
>
> App Store (iOS): https://apps.apple.com/app/id6850928474
> Product Page & 26s Demo: https://kaz-okuhata.github.io/offgrid-plus/

### X / Instagram Caption Template
> Your Swiss timepiece, chronicled across every mile & extended across all of iPhone. ⌚🌍🌙
>
> **Off-Grid+ v1.1.1** is a free, 100% offline BLE companion for Calibre D10 watches:
> • Rotating 3D Watch Passport Globe & 3× Fumé / Noir Journey Cards
> • Silent Auto-Connect, opt-in Flight Arrival Alerts & Chronometer Drift Log
> • Dynamic Island & 21-tick Linear Power Reserve Live Activity
> • Home & Lock Widgets, Offline Astronomy & 4-expression Antique Moon Face
> • 6-language offline Voice Control · Zero tracking · Built-in Demo Mode
>
> Download on the App Store: https://apps.apple.com/app/id6850928474
> Watch the 26s film: https://kaz-okuhata.github.io/offgrid-plus/
>
> #horology #independentwatchmaking #watchcollector #swisswatch #opensource
