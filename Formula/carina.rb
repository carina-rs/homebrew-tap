# Homebrew formula template for Carina
# This template is used by the release workflow to generate the actual formula.
# Placeholders: 0.27.0, 27867e627e942df15c5bb0448b282b29de01294c9d5a0f8c5f64253b14ca749e, bc1aafe629061733dd09ffc8005b60d927d9b5e57e70582cb99ecbfce6d593f2, 41bea888ab28fb4496cfa7e939ac4314eacb842652280ba4361bab146a9cb048, dfbc0018124a984484a20befe799e84fd2b96826259ffa9c2b14d613f1d633f8

class Carina < Formula
  desc "A functional infrastructure management tool"
  homepage "https://github.com/carina-rs/carina"
  version "0.27.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/carina-rs/carina/releases/download/v0.27.0/carina-0.27.0-macos-aarch64.tar.gz"
      sha256 "27867e627e942df15c5bb0448b282b29de01294c9d5a0f8c5f64253b14ca749e"
    else
      url "https://github.com/carina-rs/carina/releases/download/v0.27.0/carina-0.27.0-macos-x86_64.tar.gz"
      sha256 "bc1aafe629061733dd09ffc8005b60d927d9b5e57e70582cb99ecbfce6d593f2"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/carina-rs/carina/releases/download/v0.27.0/carina-0.27.0-linux-aarch64.tar.gz"
      sha256 "41bea888ab28fb4496cfa7e939ac4314eacb842652280ba4361bab146a9cb048"
    else
      url "https://github.com/carina-rs/carina/releases/download/v0.27.0/carina-0.27.0-linux-x86_64.tar.gz"
      sha256 "dfbc0018124a984484a20befe799e84fd2b96826259ffa9c2b14d613f1d633f8"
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
