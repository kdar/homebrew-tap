class MsiMonitorCtrl < Formula
  desc "Control MSI monitor KVM and inputs without Gaming Intelligence"
  homepage "https://github.com/kdar/msi-monitor-ctrl"
  version "0.1.3"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/kdar/msi-monitor-ctrl/releases/download/v0.1.3/msi-monitor-ctrl-aarch64-apple-darwin.tar.xz"
      sha256 "47ae95f37c3893605cb687246ae532721dfa6be022cebc7ff8c86716d82fadf2"
    end
    if Hardware::CPU.intel?
      url "https://github.com/kdar/msi-monitor-ctrl/releases/download/v0.1.3/msi-monitor-ctrl-x86_64-apple-darwin.tar.xz"
      sha256 "a051d98c1ba869e3739f4fcac03ebf582d53402c7bbf2880ebfb031ef9dd4c2e"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/kdar/msi-monitor-ctrl/releases/download/v0.1.3/msi-monitor-ctrl-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "2ff615ac417012bc9f760aad4c0907af42a118f01cb37c584d9e96ca264299a3"
    end
    if Hardware::CPU.intel?
      url "https://github.com/kdar/msi-monitor-ctrl/releases/download/v0.1.3/msi-monitor-ctrl-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "387bbbe60b3009cd927ab559cb708c68c78bae1252d6bc74f6ce5ff233badd5b"
    end
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":      {},
    "aarch64-unknown-linux-gnu": {},
    "x86_64-apple-darwin":       {},
    "x86_64-pc-windows-gnu":     {},
    "x86_64-unknown-linux-gnu":  {},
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
      bin.install "msi-monitor-ctrl"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "msi-monitor-ctrl"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "msi-monitor-ctrl"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "msi-monitor-ctrl"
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
