cask "honeycomb" do
  version "0.2.0"
  sha256 "456ea19b52b6fc2b9abc34153a7f42891f608b4da2fa72c57e46ee415f664fe2"

  url "https://github.com/smile-minecraft/HoneyComb/releases/download/v#{version}/HoneyComb_Studio_#{version}_darwin_arm64.dmg"
  name "HoneyComb Studio"
  desc "Local-first multi-agent workbench with HiveWork, honeycombd, and hc"
  homepage "https://github.com/smile-minecraft/HoneyComb"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "HoneyComb Studio.app"
  binary "#{appdir}/HoneyComb Studio.app/Contents/Resources/bin/hc"
  binary "#{appdir}/HoneyComb Studio.app/Contents/Resources/bin/hivework"
  binary "#{appdir}/HoneyComb Studio.app/Contents/Resources/bin/honeycombd"

  zap trash: "~/.honeycomb"
end
