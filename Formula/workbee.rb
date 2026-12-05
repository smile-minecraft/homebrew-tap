# v0.1.1 published assets: each url/sha256 pair below matches the GitHub Release
# tarball `workbee-<target>.tar.xz` and its `.sha256` companion (also identical to
# the cargo-dist `workbee.rb` attached to that release). Re-verify with
# `shasum -a 256 workbee-<target>.tar.xz` before any tap update.
class Workbee < Formula
  desc "Single-binary ACP / MCP swarm subagent harness"
  homepage "https://github.com/smile-minecraft/WorkBee"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/smile-minecraft/WorkBee/releases/download/v0.1.1/workbee-aarch64-apple-darwin.tar.xz"
      sha256 "c63926857f23c7d56e86168b9297727a8395f3483ef39f3171b12c66d6eba1c8"
    end
    on_intel do
      url "https://github.com/smile-minecraft/WorkBee/releases/download/v0.1.1/workbee-x86_64-apple-darwin.tar.xz"
      sha256 "4719432ab4d59f777775ebfa87c3c9f8da11c101f0df80db483b725350030a42"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/smile-minecraft/WorkBee/releases/download/v0.1.1/workbee-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "eb535ffb7c333bfd090ee5b9f2cd841b2405f6912058db520ece902429459f5e"
    end
    on_intel do
      url "https://github.com/smile-minecraft/WorkBee/releases/download/v0.1.1/workbee-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "43dc508f85f4207f8a88c387c0aaf2ae0f322fa7c63d2e0c21bbdaab73af5ab0"
    end
  end

  def install
    bin.install "workbee"
  end

  test do
    assert_match "workbee #{version}", shell_output("#{bin}/workbee --version")
  end
end
