class Sight < Formula
  desc "Rust CLI for 3D reconstruction and measurement from images and video"
  homepage "https://github.com/G9Pedro/sight#readme"
  version "0.1.2"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/G9Pedro/sight/releases/download/v0.1.2/sight-cli-aarch64-apple-darwin.tar.gz"
      sha256 "3a8fa385da8b2f83d6f1221a504e7d027f1968820692e96d33ecfed619ed0916"
    end
    if Hardware::CPU.intel?
      url "https://github.com/G9Pedro/sight/releases/download/v0.1.2/sight-cli-x86_64-apple-darwin.tar.gz"
      sha256 "82aeaa7d74c5b5fef529df0ef3df57ee89ccbbb6ab6ee35444179e2669c86c47"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/G9Pedro/sight/releases/download/v0.1.2/sight-cli-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a4b98220d85675fd59db3ba82e286942ec79140d2af02c1a7cf37157d4c02ca4"
    end
    if Hardware::CPU.intel?
      url "https://github.com/G9Pedro/sight/releases/download/v0.1.2/sight-cli-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "25ccf17a88ef62f125e4e8425e75d059cdf83d8995f6b034e7b992e34827244c"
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
      bin.install "sight"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "sight"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "sight"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "sight"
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
