cask "openrom" do
  arch arm: "arm64", intel: "x86_64"

  version "4.3.2"
  sha256 arm:   "1e73f50403f075b320f7cf06f4dabbbd5805a5785ba7a2530f394cca7a676d6f",
         intel: "0377428891088230fa37acc98e7d3b66fc163c8df0520b5d5acd610d25c5fb3d"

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
