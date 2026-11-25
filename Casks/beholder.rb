cask "beholder" do
  arch arm: "aarch64", intel: "x64"

  version "0.11.0"
  sha256 arm:   "1ba1bf10ee17a03e47b2f18bea28d4c150eecfedf92af8f1fa19645c50914817",
         intel: "7b6e27ae5965f283d12f896a8f112b7f1dc31d75d074e2fac8d76ae4f7d7d285"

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
