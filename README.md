# AttentionLab — downloads

Public distribution point for **AttentionLab**, a local-first macOS attention
instrument. The app's source lives in a private repo; this repo hosts the
signed, notarized builds and the browser extension.

## Download

**Latest release →** https://github.com/smdesai27/attentionlab-releases/releases/latest

- **macOS app:** `AttentionLab.dmg` — universal (Apple Silicon + Intel), Developer-ID signed + notarized
- **Chrome extension:** `attentionlab-extension.zip`

## Install

### 1. The app
1. Download `AttentionLab.dmg`, open it, and drag **AttentionLab** into Applications.
2. Launch it from Applications and confirm the first-run prompt (the build is
   signed + notarized, so macOS lets it run).
3. Grant **Accessibility** access when asked — that's how it reads the active
   app and window. It never captures keystrokes, screenshots, clipboard, or page contents.

### 2. The browser extension
The extension reports the active tab's domain to the local app and enforces the
focus sessions you start in the app. It isn't on the Chrome Web Store yet, so
load it manually:
1. Download and unzip `attentionlab-extension.zip`.
2. Open `chrome://extensions` and turn on **Developer mode** (top-right).
3. Click **Load unpacked** and select the unzipped folder.

It talks only to the app on `127.0.0.1` and never reads page content. Chrome
shows a "disable developer-mode extensions" notice on startup — that's expected
for any manually-loaded extension and is safe to dismiss.

## Privacy
Everything runs on your machine — no account, no cloud, no telemetry. The only
outbound call is an optional, explicitly-toggled bring-your-own-key agent
request from your own machine.

---
Builds are produced from the private `smdesai27/AttentionLab` repo and published
here. Asset download counts: [`scripts/downloads.sh`](./scripts/downloads.sh).
Release steps: [`RELEASING.md`](./RELEASING.md).
