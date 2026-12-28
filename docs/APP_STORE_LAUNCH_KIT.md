# Off-Grid+ · App Store & Community Launch Kit (`v1.2.1`)

Ready-to-use copy, 8-slide screenshot storyboard, 34-second product tour, and launch posts for App Store Connect and watch collector communities.

---

## 1. App Store Connect Metadata (`v1.2.1`)

### English (`en-US` · Primary)
- **App Name**: `Off-Grid+`
- **Subtitle** (max 30 chars): `Calibre D10 Watch Companion`
- **Category**: Utilities (Secondary: Lifestyle)
- **Promotional Text** (164/170 chars):
  > New in v1.2.1: Longitude-corrected M2+S2+K1 lunar tides with diurnal inequality, 27 global coastal resorts (Phuket to Bora Bora), and zero-tracking nearest-coast GPS.
- **What's New (`whatsNew`)**:
  > Upgraded Maréographe (3D Lunar Tide):
  > • Longitude-corrected M2+S2+K1 triple-harmonic tide engine with realistic diurnal inequality (distinct morning vs. evening tide heights), 100% offline.
  > • 27 curated beach & island resorts across 4 regions added independently of the watch's 37 major GMT cities (since watch cities don't cover coastal resorts—Asia & Japan incl. Phuket, Khao Lak, Bali, Okinawa, Shonan; Pacific & Indian Ocean; Europe & Mediterranean; Americas & Caribbean), plus 23 coastal watch cities.
  > • Opt-in nearest-coast Auto-Select (iOS): when location is already enabled, snaps to the nearest coast within 250 km using a single 3 km coarse check with zero stored coordinates and zero extra prompts.
  > • Silky C1-continuous 24-hour tide wave with subdued Past vs. luminous Future split at NOW and crisp 06/12/18 horizon ticks.
- **Keywords** (100/100 chars):
  > watch,calibre,d10,offgrid,worldtime,goldenhour,tide,passport,widget,dynamicisland,moon,alarm,gmt,ble
- **Marketing URL**: `https://kaz-okuhata.github.io/offgrid-plus/`
- **Support URL**: `https://github.com/kaz-okuhata/offgrid-plus/blob/main/SUPPORT.md`
- **Privacy Policy URL**: `https://github.com/kaz-okuhata/offgrid-plus/blob/main/PRIVACY.md`

### Japanese (`ja`)
- **App Name**: `Off-Grid+`
- **Subtitle** (30文字以内): `Calibre D10 互換時計コンパニオン`
- **Promotional Text** (98/170 chars):
  > v1.2.1新登場：経度補正M2+S2+K1日潮不等タイド、プーケット・沖縄・ワイキキ等世界27沿岸リゾート、座標非保存の最寄り海岸GPS自動選択＆滑らかな24h潮汐波。
- **What's New (`whatsNew`)**:
  > 3D フリップ潮汐計（Maréographe）を大幅アップデート：
  > • 経度補正・三重調和（M2+S2+K1）モデルへ刷新し、1日2回の満潮・干潮の高さが異なるリアルな日潮不等まで100%オフラインで再現。
  > • 時計本体に登録の37主要都市だけではカバーできない海辺のリゾートに対応するため、時計の都市設定を変えずに選べる世界27の沿岸リゾート（アジア・日本：プーケット/カオラック/サムイ島/バリ/ダナン/セブ/沖縄/湘南/グアム、太平洋・インド洋、欧州・地中海、米州・カリブ海の4地域）＋23沿岸ウォッチ都市を収録。
  > • プライバシー厳守の最寄り海岸自動選択（Auto）：位置情報がすでに許可済みのときだけ3km粗位置で250km圏内の最寄り海岸を自動表示（未許可ならダイアログを出さず、座標は一切保存・送信しません）。
  > • 滑らかな24時間潮汐波（NOWの左は過去・右は未来のマリン発光＆06/12/18目盛り）へ刷新。
- **Keywords** (90/100 chars):
  > 腕時計,時計,ワールドタイム,ゴールデンアワー,潮汐,タイド,パスポート,ウィジェット,ライブアクティビティ,月齢,天文,タイマー,アラーム,GMT,Bluetooth,オフライン

### App Store Review Notes (Reviewer Demo Instructions)
> Off-Grid+ is an independent, unofficial BLE companion for Calibre D10 compatible watches.
> Because physical watch hardware may not be available during review, a built-in **Virtual Watch Demo Mode (`Calibre D10 (Demo)`)** is included:
> 1. Launch the app and tap **"Try Demo Mode"** on the first-launch sheet (or open **Settings → Try Demo Mode**).
> 2. All 5 tabs (Quick one-shot timer gauge + Dynamic Island / Live Activity + Solar Horizon & Antique Moon Face + 3D Flip Maréographe Lunar Tide with 27 global coastal resorts + 3D Watch Passport Globe + Chronometer Drift & Power Reserve Log, Pure Voice-First commands, Alarms 1 & 2, 37-City GMT + 24h World Time Scrubber, Settings & Device Info) operate live against the virtual watch without Bluetooth hardware.
> 3. **Background & Coarse Location (`UIBackgroundModes: location`)**: Strictly **OFF by default** and opt-in under **Settings → Travel & Alerts → Arrival Timezone Alert**. When enabled by the user, iOS uses only low-power `SignificantLocationChanges` (cellular-tower region changes, zero continuous GPS) to detect flight arrivals in a new time zone and send a local notification suggesting a one-tap Home city switch. In `v1.2.1`, if location is **already authorized** by the user, the Maréographe tide card (`Auto` mode) also checks a single coarse `3 km` fix (`getCoarseLocation`) solely to match the nearest curated coast within 250 km — it **never triggers a permission prompt** when unauthorized, and **zero coordinates are stored, logged, or transmitted off-device**.
> 4. Optional In-App Tip Jar (`offgrid_tip_coffee`, `offgrid_tip_lunch`, `offgrid_tip_patron`) is strictly voluntary; all features are 100% free with no ads or subscriptions.

---

## 2. App Store Screenshots (8-Slide Storyboard · 6.9" `1320×2868`)

Staged for App Store Connect (`en-US` & `ja`) and mirrored in [`docs/appstore-screenshots-v1.2.0/`](./appstore-screenshots-v1.2.0/):

| Slide | File | Focus | Headline (EN) | Headline (JA) |
| :---: | :--- | :--- | :--- | :--- |
| **01** | `01-dynamic-island.png` | **Dynamic Island & Linear Power Reserve + 1-Second Timer** | **Dynamic Island & 1-Second Timer.**<br>Horological gauge synced to watch :00s chime. | **1秒タイマーが Dynamic Island へ。**<br>21目盛り Linear Power Reserve で時計と完全同期 |
| **02** | `02-golden-hour-astronomy.png` | **Golden & Blue Hour · Photographer's Sky & Antique Moon** | **Golden & Blue Hour. Solar Arc & Moon.**<br>Color-temperature sky, sun angle & -15m watch alarm. | **Golden & Blue Hour・太陽弧＆月齢。**<br>色温度太陽弧・太陽高度/方位角＆-15分時計アラーム |
| **03** | `03-lunar-tide-flip.png` | **Maréographe v1.2.1 — 3D Flip to M2+S2+K1 Tides & 27 Coastal Resorts** | **3D Flip to Lunar Tide.**<br>M2+S2+K1 tides, 27 beach resorts & zero-tracking nearest-coast GPS. | **3D フリップで月齢潮汐計へ。**<br>M2+S2+K1 日潮不等・世界 27 リゾート＆最寄り海岸 GPS |
| **04** | `04-world-observatory.png` | **World Time Observatory · Global Call Sweet Spot & 24h Scrubber** | **Find the Global Call Sweet Spot in 1 Glide.**<br>24h Time Scrubber for cross-border calls, Destination Sky & ±0s sync. | **国際コールの Sweet Spot を一目で。**<br>24時間タイムスクラバー・営業時間都市強調＆±0秒同期 |
| **05** | `05-watch-passport.png` | **3D Horological Watch Passport Globe & 3× Share Cards** | **Watch Passport & 3D World Archive.**<br>10-year offline journey log, constellations & 3x share cards. | **3D ウォッチパスポート地球儀。**<br>旅の軌跡を10年保存・Fumé / Noir 3× 高解像度シェア |
| **06** | `06-widgets.png` | **Home & Lock Screen Widgets (1:1 Fumé Dial & Golden Hour)** | **Home & Lock Screen Widgets.**<br>1:1 syringe hands, Golden Hour arc, 1-tap Voice & ↻ sync. | **ホーム＆ロック画面ウィジェット（1:1 造形）。**<br>段差シリンジ針・Golden Hour アーク＆↻即時同期 |
| **07** | `07-voice-first.png` | **Pure Voice-First Stage (5-Ring Acoustic Ripple + BYOK AI)** | **Pure Voice-First. 100% Offline.**<br>6 languages at 0ms — or bring your own AI key. | **話すだけで完結。6言語 0ms オフライン。**<br>APIキー不要で即実行・好みの最新AIにも切替可能 |
| **08** | `08-themes-companion.png` | **3 Fumé Themes, Silent Auto-Connect & Chronometer Log** | **3 Fumé Themes. Zero Tracking.**<br>Auto-connect, chronometer log & built-in Demo Mode. | **3種フュメテーマ・自動接続＆精度ログ。**<br>完全無料・広告ゼロ・仮想時計デモモード内蔵 |

---

## 3. Watch Collector Community Launch Posts (34-Second Product Tour)

> **Ready-to-post 34s Product Tour Video (9:16 · 1080×1920 · 30fps · Chime Audio)**: [`docs/demo.mp4`](./demo.mp4) (also live at `https://kaz-okuhata.github.io/offgrid-plus/demo.mp4`)

### 34-Second Video Chapters
- `0:00–0:04`: Fumé dial + **Golden & Blue Hour Photographer's Sky** (`SUN 18° · 246° WSW`, `-15m` watch alarm armed) transitioning into starry **ORION** & smiling **Antique Moon Face**.
- `0:04–0:09`: **3D Flip Maréographe (`PHUKET · ANDAMAN SEA ◎ GPS`)** — silky 24h `M2+S2+K1` diurnal-inequality wave (`AM 93%` vs `PM 77%`) & **27 Dedicated Coastal Resorts** beyond the watch's 37 cities.
- `0:09–0:13`: **Global Call Sweet Spot (24h World Time Scrubber)** — glides to `16:30 SGT · ✦ Call Sweet Spot` (`● 3/4 Business`), illuminating Singapore, Schaffhausen, and Tokyo in emerald while London stays quietly dimmed.
- `0:13–0:17`: Rotating **3D Watch Passport Globe** (`48,200 km`, `1.2× AROUND THE EARTH`, 10-year archive & 3× Fumé/Noir share).
- `0:17–0:22`: 36-tick Horological Gauge `+7m Once` → chime → **Dynamic Island** (`SCHAFFHAUSEN`) & Lock Screen **21-tick Linear Power Reserve** (`10:17 AM`).
- `0:22–0:26`: **Smart Companion** — Silent Auto-Connect (`88%`), Flight Arrival banner (`Landed in Tokyo?`), and dual **Chronometer Drift (`+0.12 s/day`) & Power Reserve (`88% · ~42d`)** sparklines.
- `0:26–0:30`: Pure **Voice-First Stage** (5-ring acoustic ripple) + **1:1 Fumé Widgets** cycling **Cosmic Green → Fiery Red** with `↻` sync.
- `0:30–0:34`: End card — **Off-Grid+ v1.2.1 · iOS · Android · Web · 100% Free & Offline**.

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
