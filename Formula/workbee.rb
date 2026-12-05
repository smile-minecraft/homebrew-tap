# v0.1.0 published assets: each url/sha256 pair below matches the GitHub Release
# tarball `workbee-<target>.tar.xz` and its `.sha256` companion (also identical to
# the cargo-dist `workbee.rb` attached to that release). Re-verify with
# `shasum -a 256 workbee-<target>.tar.xz` before any tap update.
class Workbee < Formula
  desc "Single-binary ACP / MCP swarm subagent harness"
  homepage "https://github.com/smile-minecraft/WorkBee"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/smile-minecraft/WorkBee/releases/download/v0.1.0/workbee-aarch64-apple-darwin.tar.xz"
      sha256 "d5920fdb1cfb9641e7bcfddd2ff2de40f005ee619237b2670ba9bb56b298f287"
    end
    on_intel do
      url "https://github.com/smile-minecraft/WorkBee/releases/download/v0.1.0/workbee-x86_64-apple-darwin.tar.xz"
      sha256 "be3fccc10165491c408e7ce1136d77564ec73b63bc5d45b506b9ef24de765c85"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/smile-minecraft/WorkBee/releases/download/v0.1.0/workbee-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "0fc15704202b171178b7b5bbd8df4cee07ba3d73799f0e77fc111c5e0c44a1e1"
    end
    on_intel do
      url "https://github.com/smile-minecraft/WorkBee/releases/download/v0.1.0/workbee-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "6eea42a6f259ad1507668710b3647db593302316a1de7c671cc113514e71f1a6"
    end
  end

  def install
    bin.install "workbee"
  end

  test do
    assert_match "workbee #{version}", shell_output("#{bin}/workbee --version")
  end
end
