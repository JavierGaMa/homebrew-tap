cask "beholder" do
  arch arm: "aarch64", intel: "x64"

  version "1.1.0"
  sha256 arm:   "bc1bc4e351187c2b56ec1b2e78db74a401f90c654ff010fbcf721b496176c025",
         intel: "848846c299552e8bffbfddfd4360504316f84f18ee2056e22b335db94ef00932"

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
