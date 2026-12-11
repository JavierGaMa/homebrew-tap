cask "beholder" do
  arch arm: "aarch64", intel: "x64"

  version "1.2.0"
  sha256 arm:   "ba6a8d6baa91a1a9e512f2f4c3a47d55fdf0d4ddcfc8f33bba1581f28b970e68",
         intel: "23b08238513b017ee7a87b5eaf5329980ad6527896a1d968d74297be5dd58b0b"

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
