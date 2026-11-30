class Spacehog < Formula
  desc "Find the hog. Feed it to your agent."
  homepage "https://github.com/Rohithgilla12/spacehog"
  version "0.1.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/Rohithgilla12/spacehog/releases/download/v0.1.0/spacehog-aarch64-apple-darwin.tar.xz"
      sha256 "30748ed5b8d4c290f0548db14a4e6f2ea8154650d618f019e030acb14d73342a"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Rohithgilla12/spacehog/releases/download/v0.1.0/spacehog-x86_64-apple-darwin.tar.xz"
      sha256 "88f54373c9b35241ec22b5fc893d0abb2f43692b120775b383a644b6f79c8913"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/Rohithgilla12/spacehog/releases/download/v0.1.0/spacehog-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "3dfb6c3e0a322ea035645e96791df83c6f0a014ecf663534676e99bbddc0b15c"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Rohithgilla12/spacehog/releases/download/v0.1.0/spacehog-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "e60609f099d7dc3e6e2f9b24812a4c1cb92cfaee16d639dc60412dd3f40447b2"
    end
  end
  license "MIT"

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
      bin.install "spacehog"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "spacehog"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "spacehog"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "spacehog"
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
