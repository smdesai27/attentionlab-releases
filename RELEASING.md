# Cutting a release

Builds come from the private app repo and are published here as Release assets.
The landing page links to the **stable** URLs
`releases/latest/download/AttentionLab.dmg` and
`releases/latest/download/attentionlab-extension.zip`, so **every release must
include assets with exactly those two names** (versioned copies are optional but
nice to keep around).

## 1. Build + sign + notarize the macOS .dmg
From the private repo, with the Apple Developer cert + notary creds configured
(see its `RELEASE.md`). Either push a `vX.Y.Z` tag to run the `release` workflow,
or build locally:
```sh
cd attention-lab
npm ci
npm run tauri build -- --target universal-apple-darwin
# signed/notarized .dmg lands in:
#   src-tauri/target/universal-apple-darwin/release/bundle/dmg/AttentionLab_<ver>_universal.dmg
```
Verify before shipping:
```sh
spctl -a -vvv -t install "AttentionLab.app"   # accepted by Gatekeeper
xcrun stapler validate "AttentionLab.app"      # notarization stapled
```

## 2. Package the extension
```sh
cd browser-extension
npm run package          # -> attentionlab-extension.zip
# (until `package` lands on main, the manual equivalent:)
# npm run build && (cd dist && zip -r ../attentionlab-extension.zip .)
```

## 3. Publish the release here
```sh
VER=0.7.3
cp "AttentionLab_${VER}_universal.dmg" AttentionLab.dmg   # stable alias the landing page links to
gh release create "v$VER" \
  --repo smdesai27/attentionlab-releases \
  --title "AttentionLab $VER" \
  --notes "macOS app + Chrome extension. See README for install + privacy." \
  AttentionLab.dmg \
  "AttentionLab_${VER}_universal.dmg" \
  attentionlab-extension.zip
```
For later versions, keep the same `AttentionLab.dmg` / `attentionlab-extension.zip`
asset names on the newest release — the landing page resolves them automatically
through `releases/latest/download/...`, so nothing on the page needs editing.

## 4. Check download counts
```sh
./scripts/downloads.sh        # defaults to smdesai27/attentionlab-releases
```
