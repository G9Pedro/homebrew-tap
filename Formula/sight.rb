class Sight < Formula
  desc "Rust CLI for 3D reconstruction and measurement from images and video"
  homepage "https://github.com/G9Pedro/sight#readme"
  version "0.1.3"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/G9Pedro/sight/releases/download/v0.1.3/sight-cli-aarch64-apple-darwin.tar.gz"
      sha256 "5df4b425f3434df39ac3f6d2f71a0aa4dbd0ac2c1abc3f8ac968742fd00a7c2a"
    end
    if Hardware::CPU.intel?
      url "https://github.com/G9Pedro/sight/releases/download/v0.1.3/sight-cli-x86_64-apple-darwin.tar.gz"
      sha256 "a190478437d2734aff27541a041331d0d9342d53d78f6a8b4febee552acadedd"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/G9Pedro/sight/releases/download/v0.1.3/sight-cli-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c25fdda2e9a459b74e79d9ff35cbaa83d7f46790bd0bb80dc4d9f499db2f6945"
    end
    if Hardware::CPU.intel?
      url "https://github.com/G9Pedro/sight/releases/download/v0.1.3/sight-cli-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "cde38c5d7c5999a8676ea893c8d9617389db9059608a672da61dae187dcb81c2"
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
