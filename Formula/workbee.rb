# v0.2.0 published assets: each url/sha256 pair below matches the GitHub Release
# tarball `workbee-<target>.tar.xz` and its `.sha256` companion (also identical to
# the cargo-dist `workbee.rb` attached to that release). Re-verify with
# `shasum -a 256 workbee-<target>.tar.xz` before any tap update.
class Workbee < Formula
  desc "Single-binary ACP / MCP swarm subagent harness"
  homepage "https://github.com/smile-minecraft/WorkBee"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/smile-minecraft/WorkBee/releases/download/v0.2.0/workbee-aarch64-apple-darwin.tar.xz"
      sha256 "0b8e91bbde9efd6303ec77b1c11ac9cf4e3d6c6a018195a49d185902e3589c1d"
    end
    on_intel do
      url "https://github.com/smile-minecraft/WorkBee/releases/download/v0.2.0/workbee-x86_64-apple-darwin.tar.xz"
      sha256 "65b54326998fd2f054909163e324eebeb8929dfd48e74ffee8d7458f7a6086b0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/smile-minecraft/WorkBee/releases/download/v0.2.0/workbee-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "f4217c4f2681ee8bb48729d2821925239c4b475d46d44e2855b8967b93dab51b"
    end
    on_intel do
      url "https://github.com/smile-minecraft/WorkBee/releases/download/v0.2.0/workbee-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "c1eb4217afd2f89c7e664465321a90fa0c126a781c6a34ca969ac9d7a62c44ce"
    end
  end

  def install
    bin.install "workbee"
  end

  test do
    assert_match "workbee #{version}", shell_output("#{bin}/workbee --version")
  end
end
