# Beholder

Download Beholder for macOS or Android. Both apps check this public tap for updates. Each release has its own version and download links.

## macOS

**macOS downloads** 1.7.1 · [Apple Silicon](https://github.com/JavierGaMa/homebrew-tap/releases/download/macos-v1.7.1/Beholder_1.7.1_aarch64.dmg) · [Intel](https://github.com/JavierGaMa/homebrew-tap/releases/download/macos-v1.7.1/Beholder_1.7.1_x64.dmg)

to use 
```bash
xattr -cr /Applications/Beholder.app
```

Install with Homebrew.

```bash
brew install --cask JavierGaMa/tap/beholder
```

To update an existing Homebrew installation, run both commands.

```bash
brew update
brew upgrade --cask beholder
```

If you installed a DMG through version 1.7.0, replace Beholder in Applications with the new version once. After that you can update in the app. The DMGs are not notarized.

## Android

**Android download** [beholder-0.6.1.apk](https://github.com/JavierGaMa/homebrew-tap/releases/download/android-v0.6.1/beholder-0.6.1.apk)

Install the signed APK. If you have version 0.6.0 or earlier, install the new APK over your existing signed release once. Future updates are available in **Settings → App updates**.

## Releases

See [all releases](https://github.com/JavierGaMa/homebrew-tap/releases) for older builds. The archives, signatures and JSON files are for automatic updates.

The **Update downloads** workflow refreshes the download links and the corresponding manifest on each stable release. macOS releases also update the cask checksums. To retry after a failed refresh, run that workflow on `main` with the public tag, such as `macos-v1.7.1` or `android-v0.6.1`.
