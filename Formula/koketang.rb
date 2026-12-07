class Koketang < Formula
  desc "TUI for running and tracking Claude Code sessions in tmux"
  homepage "https://github.com/cowboy-bebug/koketang"
  version "0.1.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/cowboy-bebug/koketang/releases/download/v0.1.0/koketang-aarch64-apple-darwin.tar.xz"
      sha256 "5025bba558d37f863224987e9e69112efbf8d5669d129d4056503f275250acf5"
    end
    if Hardware::CPU.intel?
      url "https://github.com/cowboy-bebug/koketang/releases/download/v0.1.0/koketang-x86_64-apple-darwin.tar.xz"
      sha256 "ca4ea449ad84d2f6dca1c1c33b286232445eb6f26d896683729ee6d782ce6855"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/cowboy-bebug/koketang/releases/download/v0.1.0/koketang-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "f65af1fc57ee3dfb35c940b65dc80cbec0c350b3e6fb346c86f8c1cad3b54a86"
    end
    if Hardware::CPU.intel?
      url "https://github.com/cowboy-bebug/koketang/releases/download/v0.1.0/koketang-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "269d2b48a5d44ab87be19d3a88bc852c96883bdd26aedae59ad1ea590633f369"
    end
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":      {
      koketang: [
        "kkt",
      ],
    },
    "aarch64-unknown-linux-gnu": {
      koketang: [
        "kkt",
      ],
    },
    "x86_64-apple-darwin":       {
      koketang: [
        "kkt",
      ],
    },
    "x86_64-unknown-linux-gnu":  {
      koketang: [
        "kkt",
      ],
    },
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
      bin.install "koketang"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "koketang"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "koketang"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "koketang"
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
