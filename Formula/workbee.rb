class Workbee < Formula
  desc "Single-binary CLI entrypoint for WorkBee (ACP stdio, Orchestrator MCP, Broker, init/doctor/gc)"
  homepage "https://github.com/smile-minecraft/WorkBee#readme"
  version "0.3.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/smile-minecraft/WorkBee/releases/download/v0.3.0/workbee-aarch64-apple-darwin.tar.gz"
      sha256 "bf8f132e8d3eb1095e85039b79e220bba112baad5a433dac3cf2a1f7d518936a"
    end
    if Hardware::CPU.intel?
      url "https://github.com/smile-minecraft/WorkBee/releases/download/v0.3.0/workbee-x86_64-apple-darwin.tar.gz"
      sha256 "e944bfeb0f78489071f1129655fbf3bf393e5309fe3e39403c0d751d5464f839"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/smile-minecraft/WorkBee/releases/download/v0.3.0/workbee-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "966ebdc14a540e61a2dc09d5ab4ae1d57d0faf87a2be687a4e59085a4d213fa8"
    end
    if Hardware::CPU.intel?
      url "https://github.com/smile-minecraft/WorkBee/releases/download/v0.3.0/workbee-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9fa455330ad07a475c6d698f18e8b4972e97622056bf3c50abbbe9f8d59ae255"
    end
  end
  license any_of: ["MIT", "Apache-2.0"]

  BINARY_ALIASES = {
    "aarch64-apple-darwin":               {},
    "aarch64-unknown-linux-gnu":          {},
    "aarch64-unknown-linux-musl-dynamic": {},
    "aarch64-unknown-linux-musl-static":  {},
    "x86_64-apple-darwin":                {},
    "x86_64-unknown-linux-gnu":           {},
    "x86_64-unknown-linux-musl-dynamic":  {},
    "x86_64-unknown-linux-musl-static":   {},
  }.freeze

  def target_triple
    cpu = Hardware::CPU.arm? ? "aarch64" : "x86_64"
    os = OS.mac? ? "apple-darwin" : "unknown-linux-gnu"

    "#{cpu}-#{os}"
  end

  def install_binary_aliases!
    BINARY_ALIASES[target_triple.to_sym].each do |source, dests|
      dests.each do |dest|
        bin.install_symlink bin/source.to_s => dest
      end
    end
  end

  def install
    if OS.mac? && Hardware::CPU.arm?
      bin.install "workbee"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "workbee"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "workbee"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "workbee"
    end

    install_binary_aliases!

    # Homebrew will automatically install these, so we don't need to do that
    doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
    leftover_contents = Dir["*"] - doc_files

    # Install any leftover files in pkgshare; these are probably config or
    # sample files.
    pkgshare.install(*leftover_contents) unless leftover_contents.empty?
  end
end
