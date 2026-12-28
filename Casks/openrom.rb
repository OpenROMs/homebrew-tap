cask "openrom" do
  arch arm: "arm64", intel: "x86_64"

  version "5.0.0"
  sha256 arm:   "637fa19c5e0647a5d4b459b71d2bac1453f0ec2059a1fbdd659e9ee7d056f0f7",
         intel: "052ea2cac236b7b7bea3977dc54079c2c67be1544de8341527f51b36704af950"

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
