# Homebrew formula template for Carina
# This template is used by the release workflow to generate the actual formula.
# Placeholders: 0.28.0, 79ca9008994e8e0d015a42797380d858e1d4229f5a710573fd6e8664a9099d15, ce441494f5b55312a2cdc1b2c7ace495913ca13253a89415a111244d7d5b9e60, 7a66963ba10c69d4252b31b2188328dd79a1cea38ddd4c26de187a6b800914db, a1513d0c0ebcf049ac723248b9402b6368de810259066895d9f0f0367fff4cc9

class Carina < Formula
  desc "A functional infrastructure management tool"
  homepage "https://github.com/carina-rs/carina"
  version "0.28.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/carina-rs/carina/releases/download/v0.28.0/carina-0.28.0-macos-aarch64.tar.gz"
      sha256 "79ca9008994e8e0d015a42797380d858e1d4229f5a710573fd6e8664a9099d15"
    else
      url "https://github.com/carina-rs/carina/releases/download/v0.28.0/carina-0.28.0-macos-x86_64.tar.gz"
      sha256 "ce441494f5b55312a2cdc1b2c7ace495913ca13253a89415a111244d7d5b9e60"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/carina-rs/carina/releases/download/v0.28.0/carina-0.28.0-linux-aarch64.tar.gz"
      sha256 "7a66963ba10c69d4252b31b2188328dd79a1cea38ddd4c26de187a6b800914db"
    else
      url "https://github.com/carina-rs/carina/releases/download/v0.28.0/carina-0.28.0-linux-x86_64.tar.gz"
      sha256 "a1513d0c0ebcf049ac723248b9402b6368de810259066895d9f0f0367fff4cc9"
    end
  end

  def install
    bin.install "carina"
    bin.install "carina-lsp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/carina --version")
  end
end
