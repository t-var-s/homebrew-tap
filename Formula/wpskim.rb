class Wpskim < Formula
  desc "A CLI tool to retrieve external links, e-mails and documents from WordPress sites"
  homepage "https://github.com/t-var-s/wpskim"
  version "0.4.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/t-var-s/wpskim/releases/download/v0.4.0/wpskim-aarch64-apple-darwin.tar.xz"
      sha256 "6db5c889f150641ebae5135ab2e687c11bd71e2502f8c094f22ca4e9909cdd72"
    end
    if Hardware::CPU.intel?
      url "https://github.com/t-var-s/wpskim/releases/download/v0.4.0/wpskim-x86_64-apple-darwin.tar.xz"
      sha256 "1dd56c10216e7d496d582f22681dcce16f013eb61087c4cee2d5f1fbecf80294"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/t-var-s/wpskim/releases/download/v0.4.0/wpskim-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "4306b6be5fd942bd313581431bc879a55c727829b40866fa5e75e57d1c569449"
    end
    if Hardware::CPU.intel?
      url "https://github.com/t-var-s/wpskim/releases/download/v0.4.0/wpskim-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "49e46947d069d3a657206e4a9b156515ef967645a284d0d437be49de81b6ccfe"
    end
  end
  license "AGPL-3.0-only"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":      {},
    "aarch64-unknown-linux-gnu": {},
    "x86_64-apple-darwin":       {},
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
      bin.install "wpskim"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "wpskim"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "wpskim"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "wpskim"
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
