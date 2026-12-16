cask "beholder" do
  arch arm: "aarch64", intel: "x64"

  version "1.5.0"
  sha256 arm:   "b70b6ea7b1b4a6b90ef6ee3b56105c6483072c4003204c533d0b7b7bef129dc6",
         intel: "63fbce64d46e3a346a3a11b5b8f4d5d0c9e5f74f2b85a7ca6004e3ea7f296c5c"

  url "https://github.com/JavierGaMa/beholder/releases/download/v#{version}/Beholder_#{version}_#{arch}.dmg"
  name "Beholder"
  desc "Network traffic inspector for React Native apps on Android emulators"
  homepage "https://github.com/JavierGaMa/beholder"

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
