# v0.1.3 published assets: each url/sha256 pair below matches the GitHub Release
# tarball `workbee-<target>.tar.xz` and its `.sha256` companion (also identical to
# the cargo-dist `workbee.rb` attached to that release). Re-verify with
# `shasum -a 256 workbee-<target>.tar.xz` before any tap update.
class Workbee < Formula
  desc "Single-binary ACP / MCP swarm subagent harness"
  homepage "https://github.com/smile-minecraft/WorkBee"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/smile-minecraft/WorkBee/releases/download/v0.1.3/workbee-aarch64-apple-darwin.tar.xz"
      sha256 "9731361fc091ba1ee8df0ce680b34519658ba22b1477cf81a07dbd495615b767"
    end
    on_intel do
      url "https://github.com/smile-minecraft/WorkBee/releases/download/v0.1.3/workbee-x86_64-apple-darwin.tar.xz"
      sha256 "e97f9f20d93eef731e544b1aa1472e2ebc8716dcdb1a345d9fe2ba13f2cd6658"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/smile-minecraft/WorkBee/releases/download/v0.1.3/workbee-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "c04dfe27a666d0a29e1852cb9cd98e0f314df78813fbce96ba696dacd2cf3acf"
    end
    on_intel do
      url "https://github.com/smile-minecraft/WorkBee/releases/download/v0.1.3/workbee-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "61a846ac45d7a1a7474dfd8e0c6bc2ec22632c4546d687457c04a9c579ad218e"
    end
  end

  def install
    bin.install "workbee"
  end

  test do
    assert_match "workbee #{version}", shell_output("#{bin}/workbee --version")
  end
end
