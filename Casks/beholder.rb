cask "beholder" do
  arch arm: "aarch64", intel: "x64"

  version "1.7.0"
  sha256 arm:   "a6c7c3549e24761591e1eb01995c3567288c52611df4d429984274114997ca2a",
         intel: "5fddbdfe70d17be609c4f9b6c6d0413dfeb5c402a4bc704c216d9b4c34d47df3"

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
