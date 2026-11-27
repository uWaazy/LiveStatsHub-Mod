[English](README.md) | [Português (BR)](README.pt-BR.md) | [Español](README.es.md)

# Live Stats Hub — eFootball PES 2021

Universal, patch-agnostic real-time Career Statistics Hub for **eFootball PES 2021** (Master League & Become a Legend).

<p align="center">
  <img src="preview/live_stats_hub_preview.gif" alt="Live Stats Hub Fullscreen Hub" width="768" />
</p>

## Live Master League Home Carousel (Leagues & Cups)

<p align="center">
  <img src="preview/preview-mlhome-carousel.gif" alt="Master League Home Leagues and Cups" width="768" />
</p>

## First-Run Career History Sync

<p align="center">
  <img src="preview/preview-firstsave.gif" alt="First-Run Real History Sync" width="768" />
</p>

## Features
- **Live Master League Home Carousel:** Browse every league, cup, and country worldwide directly on the Master League Home screen (`L1/R1` or `[ / ]` for country, `L2/R2` or `- / =` for league/cup, `R3` or `F6` for quick stats).
- **Fullscreen Stats Hub (`L3+R3` or `F7` / `Insert`):** Standings, Knockout Brackets, Top Scorers, Assists, Best XI, Club Rosters, Career Archive, and Watchlist synced bidirectionally with PES 2021's native favorites.
- **Real Career History & Former Clubs:** 100% native C++ sync of real-world pre-Master League appearances, goals, assists, and former club spells with HD emblems + 3-mode filter (`Combined`, `Master League Only`, `Real Career Only`).
- **Dynamic Ex-Club Crowd Boos (`F11`):** In-match ball-holder detection triggers crowd reactions when former players touch the ball.
- **Universal Controller & Keyboard Support:** Auto-detects **Xbox**, **PlayStation (DualShock 4 / DualSense)**, **Nintendo Switch Pro**, **DirectInput/HID**, and **Keyboard** with adaptive button prompts and conflict-free keyboard shortcuts.
- **Multi-Language (`EN` / `PT-BR` / `ES`):** Auto-detects your game/system language, plus instant live switching via `F8`.

## Installation
1. Download the latest `LiveStatsHub_v*.zip` from **Releases** (or Patreon) and verify its `SHA-256` hash.
2. Extract the `modules` folder into your PES 2021 Sider directory.
3. Ensure `luajit.ext.enabled = 1` is enabled in `sider.ini` and add:
   ```ini
   lua.module = "LiveStatsHub.lua"
   ```
4. Launch PES 2021 via Sider and open any Master League save.

## Privacy & Security
- Network access occurs **only** during the initial real-world career history sync to fetch public football statistics datasets (cached locally in `modules\LiveStatsHub\data\`). No telemetry, no accounts, no personal data leaves your PC.
- Release binaries are compiled with MSVC Control Flow Guard (`/guard:cf`), 64-bit ASLR, DEP, and verified via SHA-256 (`certutil -hashfile LiveStatsHub.dll SHA256`).

## Support & License
- Support the project: [Ko-fi](https://ko-fi.com/uWaazy)
- License: Proprietary — see [LICENSE](LICENSE).
