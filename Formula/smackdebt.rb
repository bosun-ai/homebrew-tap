class Smackdebt < Formula
  desc "Find costly code debt and see whether your changes make it better"
  homepage "https://github.com/bosun-ai/smackdebt"
  version "0.4.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/bosun-ai/smackdebt/releases/download/v0.4.1/smackdebt-aarch64-apple-darwin.tar.xz"
      sha256 "087b88c3a378f704a6007b1bea01bdb484225c05b0063379693cbb9f5f76a2ca"
    end
    if Hardware::CPU.intel?
      url "https://github.com/bosun-ai/smackdebt/releases/download/v0.4.1/smackdebt-x86_64-apple-darwin.tar.xz"
      sha256 "64d056c5f31196c7440df89a3801940ef163d33c3e59abc1b2c9f5ca43b88f24"
    end
  end
  if OS.linux?
    if Hardware::CPU.intel?
      url "https://github.com/bosun-ai/smackdebt/releases/download/v0.4.1/smackdebt-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "e1f39cee2e284b681cdb15595554ff7be61ab9caf1dbc84d9c8451ce578a8dcb"
    end
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin": {},
    "x86_64-apple-darwin": {},
    "x86_64-unknown-linux-gnu": {}
  }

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
      bin.install "smackdebt"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "smackdebt"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "smackdebt"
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
