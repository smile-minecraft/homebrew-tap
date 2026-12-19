cask "honeycomb" do
  version "0.1.0"
  sha256 "e233eb305ad51a82c5d502950658bdd60eef2f5cc44c752f63ab608b1e4056ed"

  url "https://github.com/smile-minecraft/HoneyComb/releases/download/v#{version}/HoneyComb-#{version}-darwin-arm64.dmg"
  name "HoneyComb Studio"
  desc "Local-first multi-agent workbench with HiveWork, honeycombd, and hc"
  homepage "https://github.com/smile-minecraft/HoneyComb"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "HoneyComb Studio.app"
  binary "#{appdir}/HoneyComb Studio.app/Contents/MacOS/hc"
  binary "#{appdir}/HoneyComb Studio.app/Contents/MacOS/hivework"
  binary "#{appdir}/HoneyComb Studio.app/Contents/MacOS/honeycomb-desktop"
  binary "#{appdir}/HoneyComb Studio.app/Contents/MacOS/honeycomb-mobile"
  binary "#{appdir}/HoneyComb Studio.app/Contents/MacOS/honeycomb-studio"
  binary "#{appdir}/HoneyComb Studio.app/Contents/MacOS/honeycombd"

  zap trash: "~/.honeycomb"
end
