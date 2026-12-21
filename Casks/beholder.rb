cask "beholder" do
  arch arm: "aarch64", intel: "x64"

  version "1.3.0"
  sha256 arm:   "e21efb0df1258961482b2af713c48b3020cf6bcf6596477bbf135fe747c873b0",
         intel: "356e27a7fc8d2dc210e58f3cde3cb3e292f70dd8fdabdf7197762293813ebd74"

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
