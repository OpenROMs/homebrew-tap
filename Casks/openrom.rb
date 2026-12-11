cask "openrom" do
  arch arm: "arm64", intel: "x86_64"

  version "4.3.1"
  sha256 arm:   "2be29beba2c08036c537e9660daf23d3b4317f45ab71121ac7ad1bb61c7c68e1",
         intel: "4fdf8f7e5df2a25b53b0133c55a9d619688640c764f1a39b6651e5eb0652adf2"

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
