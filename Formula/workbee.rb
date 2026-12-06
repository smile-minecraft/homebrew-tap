# v0.1.5 published assets: each url/sha256 pair below matches the GitHub Release
# tarball `workbee-<target>.tar.xz` and its `.sha256` companion (also identical to
# the cargo-dist `workbee.rb` attached to that release). Re-verify with
# `shasum -a 256 workbee-<target>.tar.xz` before any tap update.
class Workbee < Formula
  desc "Single-binary ACP / MCP swarm subagent harness"
  homepage "https://github.com/smile-minecraft/WorkBee"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/smile-minecraft/WorkBee/releases/download/v0.1.5/workbee-aarch64-apple-darwin.tar.xz"
      sha256 "83ec09954a1f59736e3d9e11a95bfe9c6009bd4330788060aa471c9bd5d8c9c5"
    end
    on_intel do
      url "https://github.com/smile-minecraft/WorkBee/releases/download/v0.1.5/workbee-x86_64-apple-darwin.tar.xz"
      sha256 "845bedecc06d776cb6cfda3ec53fbea24af4b4a4cea33ead3c026f9281238953"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/smile-minecraft/WorkBee/releases/download/v0.1.5/workbee-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "efe1dcc1b3a2fdc5fad69be7f1ca59d213a3f165c1dc0acf5e35646d7e25553c"
    end
    on_intel do
      url "https://github.com/smile-minecraft/WorkBee/releases/download/v0.1.5/workbee-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "e63ed808f11b171d39cb4a343d921ed3b3e70af910c1c336c8e8dce162be8510"
    end
  end

  def install
    bin.install "workbee"
  end

  test do
    assert_match "workbee #{version}", shell_output("#{bin}/workbee --version")
  end
end
