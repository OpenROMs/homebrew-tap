cask "openrom" do
  arch arm: "arm64", intel: "x86_64"

  version "4.3.0"
  sha256 arm:   "52ef618c2a97b0d8fa14ae49d81b0d5d6b67055fbf2acb9c61785072bdf95133",
         intel: "aafbb53117db9e0f671e163e65643e80e736e0a1d12540c6ece0dee42d328bfe"

  url "https://github.com/M5Devs/OpenROM/releases/download/v#{version}/OpenROM-v#{version}_macOS_#{arch}.dmg"
  name "OpenROM"
  desc "Universal retro gaming and ROM management toolkit"
  homepage "https://github.com/M5Devs/OpenROM"

  depends_on macos: :monterey

  app "OpenROM.app"

  zap trash: [
    "~/Library/Application Support/OpenROM",
    "~/Library/Preferences/com.m5dev.openrom.plist",
  ]
end
