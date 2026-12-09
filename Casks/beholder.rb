cask "beholder" do
  arch arm: "aarch64", intel: "x64"

  version "0.15.0"
  sha256 arm:   "671c34d214feb64104d1bc45b54596f03aeaaa27d16b12a3c860aaec63df3b72",
         intel: "a9eb211c49c674fad2fe21d3fdba066cb104a7812d6f134bf486284a4f678e59"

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
