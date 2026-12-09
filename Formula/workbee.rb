class Workbee < Formula
  desc "Single-binary CLI entrypoint for WorkBee (ACP stdio, Orchestrator MCP, Broker, init/doctor/gc)"
  homepage "https://github.com/smile-minecraft/WorkBee#readme"
  version "0.4.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/smile-minecraft/WorkBee/releases/download/v0.4.0/workbee-aarch64-apple-darwin.tar.gz"
      sha256 "2bb21d9400a4c1c1b616e81ef1f7835811204c57e3bcc8ca0d02724e5481d035"
    end
    if Hardware::CPU.intel?
      url "https://github.com/smile-minecraft/WorkBee/releases/download/v0.4.0/workbee-x86_64-apple-darwin.tar.gz"
      sha256 "e1d05921b708ca414c9203fd9d38ffa6ea8bb1d92ea1c3b8d017431ec7f236e7"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/smile-minecraft/WorkBee/releases/download/v0.4.0/workbee-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5ab599b4dc6f3c1cad4d60c1c1f6d5195d2ba604b6a1f202f9b993ed514c2923"
    end
    if Hardware::CPU.intel?
      url "https://github.com/smile-minecraft/WorkBee/releases/download/v0.4.0/workbee-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2a57f31ed91f0843067d5be9111416f378db352afd5a3a5b31b0e40215eb801d"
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
