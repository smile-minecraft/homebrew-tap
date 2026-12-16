class Workbee < Formula
  desc "Single-binary CLI entrypoint for WorkBee (ACP stdio, Orchestrator MCP, Broker, init/doctor/gc)"
  homepage "https://github.com/smile-minecraft/WorkBee#readme"
  version "0.6.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/smile-minecraft/WorkBee/releases/download/v0.6.0/workbee-aarch64-apple-darwin.tar.gz"
      sha256 "0e0a9124d755d12d6af361b496b86d4e2aca996a086b3f97487e74dbb7974bf9"
    end
    if Hardware::CPU.intel?
      url "https://github.com/smile-minecraft/WorkBee/releases/download/v0.6.0/workbee-x86_64-apple-darwin.tar.gz"
      sha256 "663d1aea438ef97086863b5823ceb22f4e5efc277aa4ec3c732b1eedebaefafa"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/smile-minecraft/WorkBee/releases/download/v0.6.0/workbee-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5a3978b7703a9763c8fffc1804e4581b00dbc1e04273aae52fda8e98c9b213cd"
    end
    if Hardware::CPU.intel?
      url "https://github.com/smile-minecraft/WorkBee/releases/download/v0.6.0/workbee-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "bab4b3f7e1d39bca61c7863e799dbb4ad909f5c65d510ac28269feabfbcbcb56"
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
