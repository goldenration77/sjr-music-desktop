# SJR Music — desktop app (v2.6, HTML)

The v2.6 player — the one that was the native Android app — as one HTML file,
wrapped as a desktop app with [Pake](https://github.com/tw93/Pake) (Tauri +
the system webview, a few MB on disk). No Java, no install step to try it:
double-click `dist/index.html` and it runs in a browser.

Same look as the Android build: black-green screen, Comfortaa, #1DB954 green,
the a–z / artist / album / recent pivot, the mini player, the bottom
navigation, the Metadata card, the accent swatches, XSPF playlists.

## What is in this folder

- `dist/index.html` — the whole player, one self-contained file.
- `icon.png` — 1024 px app icon (green disc, white note).
- `pake.json` — the Pake config: local build `./dist`, window 1280×800
  (smallest 900×600), title "SJR Music", dark mode, version 2.6.0.
- `build.sh` / `build.ps1` — install the Pake CLI and build.
- `README.md` — this file.

## Build it

Needs Node 22.12+ and Rust (the Pake CLI offers to install Rust when it is
missing). Windows also wants WebView2 (it ships with Windows 10/11) and the
MSVC build tools; macOS wants Xcode's command line tools.

```sh
cd desktop-v26
npm install -g pake-cli
pake --config pake.json --json
```

or just run `./build.sh` (macOS/Linux) / `.\build.ps1` (Windows). The installer
lands in the folder Pake prints in its JSON output (`outputs[].path`):
`.msi` on Windows, `.dmg`/`.app` on macOS, `.deb`/`.AppImage` on Linux.

Run it from this folder — a relative `url` in the config resolves against the
working directory.

## What it does (same as the v2.6 Android build)

- **Library**: the folder you pick (4 folders deep); title, artist, album and
  cover art from the files' own tags — MP3 (ID3v1/v2), FLAC, Ogg Vorbis /
  Opus, M4A (MP4 atoms). Search box, four sort pivots (album groups the list
  under album headings), shuffle all.
- **Playing**: big cover, title, artist, album, seek bar, shuffle / previous /
  play-pause / next / repeat, volume, and the **Metadata** card (title, artist,
  album, file, format, size, duration, added).
- **Queue**: UP NEXT with numbers, click a row to jump, clear.
- **Settings**: folder (choose / rescan / forget), playlists (open, create,
  save, close), the Windows Phone **accent** swatches plus "auto — from cover
  art", the tag reader note.
- **About**: what it is and the keyboard shortcuts.
- **Mini player** and the **bottom navigation** (Library / Playing / Queue /
  Settings / About). The layout follows the window width: below 600 px one
  column, 600–1099 px two panes (player pinned on the left), from 1100 px the
  phone frame with the side navigation.
- Cover art is cached as 128 px JPEGs (in the page's IndexedDB cache); the
  accent, sort, volume, shuffle, repeat and the last track live in
  localStorage.
- Playlists are XSPF files: create one by ticking tracks, save the current
  list, or open one to replace the library view with it.

## Audio

Everything the browser can decode: MP3, WAV, FLAC, Ogg Vorbis / Opus, M4A
(AAC). Chromium (Windows WebView2, Chrome, Edge) plays all of them; on macOS
and Linux WebKit may not decode Opus/FLAC — that is the webview's limit.

## Keyboard

| Action | Key |
| --- | --- |
| Play / pause | Space |
| Next / previous | N / P |
| Seek 5 s | ← / → |
| Volume | ↑ / ↓ |
| Shuffle | S |
| Repeat off / all / one | R |
| Mute | M |
| Search | / |

## If you change the page

Edit `dist/index.html` (it must stay at the root of the folder that is
packaged), then run the build again.
