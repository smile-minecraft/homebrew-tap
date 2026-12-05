# v0.1.2 published assets: each url/sha256 pair below matches the GitHub Release
# tarball `workbee-<target>.tar.xz` and its `.sha256` companion (also identical to
# the cargo-dist `workbee.rb` attached to that release). Re-verify with
# `shasum -a 256 workbee-<target>.tar.xz` before any tap update.
class Workbee < Formula
  desc "Single-binary ACP / MCP swarm subagent harness"
  homepage "https://github.com/smile-minecraft/WorkBee"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/smile-minecraft/WorkBee/releases/download/v0.1.2/workbee-aarch64-apple-darwin.tar.xz"
      sha256 "071fa815e0d51ef0e77035d5bf15f5eefbfdd5a8ea38758a77efadb9c7bedb20"
    end
    on_intel do
      url "https://github.com/smile-minecraft/WorkBee/releases/download/v0.1.2/workbee-x86_64-apple-darwin.tar.xz"
      sha256 "898b3c618f3a9cfdb892986322b84c4f21e93b5201b7e496f9d774ec2c3c0c17"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/smile-minecraft/WorkBee/releases/download/v0.1.2/workbee-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "40b1b883bb90208da968c186cc0aff00cccb2f9fda3d074f2e20cfeb2bfc0b01"
    end
    on_intel do
      url "https://github.com/smile-minecraft/WorkBee/releases/download/v0.1.2/workbee-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "c2d171f4da394f2def74520dfb0d4c3b3669b596538a494b08750ba7fe9e6623"
    end
  end

  def install
    bin.install "workbee"
  end

  test do
    assert_match "workbee #{version}", shell_output("#{bin}/workbee --version")
  end
end
