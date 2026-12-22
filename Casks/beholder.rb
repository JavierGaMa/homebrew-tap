cask "beholder" do
  arch arm: "aarch64", intel: "x64"

  version "1.7.2"
  sha256 arm:   "ef43d1bc1990490389d1c9762db751b4e3804a738cdb9bd27d26f7df40b96103",
         intel: "5f26cdb951442df76bf89efb8358e38d974425a8469869ea63c38170d27a181c"

  url "https://github.com/JavierGaMa/homebrew-tap/releases/download/macos-v#{version}/Beholder_#{version}_#{arch}.dmg"
  name "Beholder"
  desc "Network traffic inspector for React Native apps on Android emulators"
  homepage "https://github.com/JavierGaMa/homebrew-tap"

  app "Beholder.app"

  uninstall quit: "dev.beholder.app"

  zap trash: [
    "~/Library/Application Support/dev.beholder.app",
    "~/Library/Caches/dev.beholder.app",
    "~/Library/Caches/beholder",
    "~/Library/WebKit/dev.beholder.app",
    "~/Library/WebKit/beholder",
    "~/Library/Preferences/dev.beholder.app.plist",
    "~/Library/Preferences/beholder.plist",
    "~/Library/Saved Application State/dev.beholder.app.savedState",
  ]
end
