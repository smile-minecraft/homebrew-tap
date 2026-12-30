cask "honeycomb" do
  version "0.3.0"
  sha256 "424465035d8849a639adf0e6f7ccf5fb5a7c7b5389000d62a9f824ab85fb5af9"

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
