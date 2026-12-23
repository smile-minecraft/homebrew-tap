cask "machelper" do
  version "0.9.3"
  sha256 "8f7e9fe246512f96f8f411ecb152c2b116f0fa3010584bad64993e4f545c9fab"

  url "https://github.com/smile-minecraft/MacHelper/releases/download/v#{version}/MacHelper-#{version}.dmg"
  name "MacHelper"
  desc "Menu bar system monitor, fan control and cleanup utility"
  homepage "https://github.com/smile-minecraft/MacHelper"

  depends_on macos: :sonoma

  app "MacHelper.app"
  binary "#{appdir}/MacHelper.app/Contents/MacOS/machelper-cli", target: "machelper"

  uninstall launchctl: [
              "com.machelper.MacHelper.AutoClean",
              "com.machelper.MacHelper.MonitorAgent",
            ],
            quit:      "com.machelper.MacHelper"

  zap delete: "/Library/Application Support/MacHelper",
      trash:  [
        "~/Library/Application Support/MacHelper",
        "~/Library/Caches/com.machelper.MacHelper",
        "~/Library/HTTPStorages/com.machelper.MacHelper",
        "~/Library/Logs/MacHelper",
        "~/Library/Preferences/com.machelper.MacHelper.plist",
        "~/Library/Saved Application State/com.machelper.MacHelper.savedState",
      ]
end
