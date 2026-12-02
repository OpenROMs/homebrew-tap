cask "openrom" do
  arch arm: "arm64", intel: "x86_64"

  version :latest
  sha256 :no_check

  url "https://github.com/M5Devs/OpenROM/releases/latest/download/OpenROM_macOS_#{arch}.dmg"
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
