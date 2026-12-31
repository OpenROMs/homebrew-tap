cask "openrom" do
  arch arm: "arm64", intel: "x86_64"

  version "5.2.1"
  sha256 arm:   "b3cd20effcbcf46fe23e0f883ad0a8a7dbda0d8aae9db80553cc05133ff024b8",
         intel: "441540d82be3e168bf4d36bc0e38ff16f808076b36f84eaaa74de19c13c14026"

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
