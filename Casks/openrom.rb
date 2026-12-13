cask "openrom" do
  arch arm: "arm64", intel: "x86_64"

  version "4.5.0"
  sha256 arm:   "33303a479a08c929b9d9f67e2d9df5abb433c27e8628d0cde9876a0ab89b1723",
         intel: "3376493e6aff1c5098322dc76d4a5a21d14c894502f2799004e8f33b0fc52ce7"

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
