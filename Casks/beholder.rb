cask "beholder" do
  arch arm: "aarch64", intel: "x64"

  version "1.7.1"
  sha256 arm:   "f02bec47ed3bd29bf496cc59c3e35b59c217c15675f31e226f7e33405d61280c",
         intel: "a4ca8b63d630b8a465010ef90ecc3a7630265afb759df1bb343c3d6a45fe25f7"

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
