# Homebrew formula template for Carina
# This template is used by the release workflow to generate the actual formula.
# Placeholders: 0.26.0, 2f79a96954aad70b93ee4ea0b227a8d1083ed33f29c42c2b73838790e0dcd2e4, 60bd7b6daaf9be4505c2d1fcf33bf16ef4cb96624666a5ad634b7bf4324315a0, 34da5d58655c93376e25225de7808947d723a2f296fc3e8424b104177a1423ef, 330cabd0919d995bdb0febd18f55eebd6f0c4d57d3f7c3f661172d643d47148e

class Carina < Formula
  desc "A functional infrastructure management tool"
  homepage "https://github.com/carina-rs/carina"
  version "0.26.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/carina-rs/carina/releases/download/v0.26.0/carina-0.26.0-macos-aarch64.tar.gz"
      sha256 "2f79a96954aad70b93ee4ea0b227a8d1083ed33f29c42c2b73838790e0dcd2e4"
    else
      url "https://github.com/carina-rs/carina/releases/download/v0.26.0/carina-0.26.0-macos-x86_64.tar.gz"
      sha256 "60bd7b6daaf9be4505c2d1fcf33bf16ef4cb96624666a5ad634b7bf4324315a0"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/carina-rs/carina/releases/download/v0.26.0/carina-0.26.0-linux-aarch64.tar.gz"
      sha256 "34da5d58655c93376e25225de7808947d723a2f296fc3e8424b104177a1423ef"
    else
      url "https://github.com/carina-rs/carina/releases/download/v0.26.0/carina-0.26.0-linux-x86_64.tar.gz"
      sha256 "330cabd0919d995bdb0febd18f55eebd6f0c4d57d3f7c3f661172d643d47148e"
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
