# v0.1.4 published assets: each url/sha256 pair below matches the GitHub Release
# tarball `workbee-<target>.tar.xz` and its `.sha256` companion (also identical to
# the cargo-dist `workbee.rb` attached to that release). Re-verify with
# `shasum -a 256 workbee-<target>.tar.xz` before any tap update.
class Workbee < Formula
  desc "Single-binary ACP / MCP swarm subagent harness"
  homepage "https://github.com/smile-minecraft/WorkBee"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/smile-minecraft/WorkBee/releases/download/v0.1.4/workbee-aarch64-apple-darwin.tar.xz"
      sha256 "062aa4d39748ae4a75977a09909f05355c5c988fd510cc504da8671e6541af1b"
    end
    on_intel do
      url "https://github.com/smile-minecraft/WorkBee/releases/download/v0.1.4/workbee-x86_64-apple-darwin.tar.xz"
      sha256 "d452618eec65dfdf033130c1422ad89267b2bc9200207bb793eb0331626b89af"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/smile-minecraft/WorkBee/releases/download/v0.1.4/workbee-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "394b71b560ff44fe84d71c7fcf30ebc413ad935ec31f6657d6a52d77080f5330"
    end
    on_intel do
      url "https://github.com/smile-minecraft/WorkBee/releases/download/v0.1.4/workbee-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "f83dff94060bc92f08f2b6fd84b2655f5ef66620ddca9f2af47237754393aa64"
    end
  end

  def install
    bin.install "workbee"
  end

  test do
    assert_match "workbee #{version}", shell_output("#{bin}/workbee --version")
  end
end
