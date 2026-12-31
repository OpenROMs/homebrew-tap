cask "openrom" do
  arch arm: "arm64", intel: "x86_64"

  version "5.3.0"
  sha256 arm:   "e97cd834a84ab2646e66aed1584118f3265287acc9e0fd8f58d1a0d6ce457188",
         intel: "19c50970c0086fae08fa37334d72172b5bba3307c58e56462b0396e66f49d887"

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
