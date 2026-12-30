cask "openrom" do
  arch arm: "arm64", intel: "x86_64"

  version "5.2.0"
  sha256 arm:   "778c5bed9ec6dc6e5e904e4389c7c013f01c1c69403a80fe51e540c312a0b8e9",
         intel: "7593e4725cee7111144730fbb47615073ffae2e55da6a7d099b771704672c327"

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
