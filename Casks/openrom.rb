cask "openrom" do
  arch arm: "arm64", intel: "x86_64"

  version "4.1.1"
  sha256 arm:   "7ea5113df271ac29c46cbb76c702a7f9f3da23270bb2f53b9ec7ece25b473134",
         intel: "364a6f7dedd7cf0325686c3d5f3cac57003f12b0658df917309d83cc25383136"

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
