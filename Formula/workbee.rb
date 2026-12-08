class Workbee < Formula
  desc "Single-binary CLI entrypoint for WorkBee (ACP stdio, Orchestrator MCP, Broker, init/doctor/gc)"
  homepage "https://github.com/smile-minecraft/WorkBee#readme"
  version "0.3.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/smile-minecraft/WorkBee/releases/download/v0.3.1/workbee-aarch64-apple-darwin.tar.gz"
      sha256 "e5903fc7d0fc8b2c06590197b5b447f8abb509927b269746b87437f2b88c5bf3"
    end
    if Hardware::CPU.intel?
      url "https://github.com/smile-minecraft/WorkBee/releases/download/v0.3.1/workbee-x86_64-apple-darwin.tar.gz"
      sha256 "d77190817f1ece2a1c8ce86fb0e3bda65e791f3d0a32f5d356e0147e06bb44ed"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/smile-minecraft/WorkBee/releases/download/v0.3.1/workbee-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c3bcf4ca15504bcf301a3ecb1607ef4545478fe5f8392f781f70cd42f1be3cea"
    end
    if Hardware::CPU.intel?
      url "https://github.com/smile-minecraft/WorkBee/releases/download/v0.3.1/workbee-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ec4cb409638984d00512bb4d4fba2fae241f31c946fe17338c0690cfe0505639"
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
