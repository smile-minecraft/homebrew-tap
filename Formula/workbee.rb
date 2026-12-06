# v0.1.6 published assets: each url/sha256 pair below matches the GitHub Release
# tarball `workbee-<target>.tar.xz` and its `.sha256` companion (also identical to
# the cargo-dist `workbee.rb` attached to that release). Re-verify with
# `shasum -a 256 workbee-<target>.tar.xz` before any tap update.
class Workbee < Formula
  desc "Single-binary ACP / MCP swarm subagent harness"
  homepage "https://github.com/smile-minecraft/WorkBee"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/smile-minecraft/WorkBee/releases/download/v0.1.6/workbee-aarch64-apple-darwin.tar.xz"
      sha256 "fadf743b7afb3b5eb71b5fba24db352238e2ba3fe686ca2f73d1ef2d2dc98648"
    end
    on_intel do
      url "https://github.com/smile-minecraft/WorkBee/releases/download/v0.1.6/workbee-x86_64-apple-darwin.tar.xz"
      sha256 "6f047b5930508daa52ea823b282c935b26867e8a0aba5edc107ab612b5063481"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/smile-minecraft/WorkBee/releases/download/v0.1.6/workbee-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "0aee4677e15018816f235ea3b209ead9b74298f50a67d5586baa745b61f8992a"
    end
    on_intel do
      url "https://github.com/smile-minecraft/WorkBee/releases/download/v0.1.6/workbee-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "5837c96ea2195c9af54131fed00468a9a358eb2b0b208a4a5478ec29cd55cc73"
    end
  end

  def install
    bin.install "workbee"
  end

  test do
    assert_match "workbee #{version}", shell_output("#{bin}/workbee --version")
  end
end
