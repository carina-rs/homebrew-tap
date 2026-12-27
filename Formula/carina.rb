# Homebrew formula template for Carina
# This template is used by the release workflow to generate the actual formula.
# Placeholders: 0.24.0, fa89915588f53d24c7bbfb9e962e3a22f97abfea6920ecfa762126012842205e, a79b4ee51b451cb0ad6b490f43b6c3f585d922de6bf48e29be71489cee28b6ba, a1070894cb11b365f08704d0a9a1d9d9ea108357bcf1e015fede5472c15dacf5, a8e4c408295f6cb3d0f1ecc2a8f19e685f5173077d53b07781711a03bbed0f4b

class Carina < Formula
  desc "A functional infrastructure management tool"
  homepage "https://github.com/carina-rs/carina"
  version "0.24.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/carina-rs/carina/releases/download/v0.24.0/carina-0.24.0-macos-aarch64.tar.gz"
      sha256 "fa89915588f53d24c7bbfb9e962e3a22f97abfea6920ecfa762126012842205e"
    else
      url "https://github.com/carina-rs/carina/releases/download/v0.24.0/carina-0.24.0-macos-x86_64.tar.gz"
      sha256 "a79b4ee51b451cb0ad6b490f43b6c3f585d922de6bf48e29be71489cee28b6ba"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/carina-rs/carina/releases/download/v0.24.0/carina-0.24.0-linux-aarch64.tar.gz"
      sha256 "a1070894cb11b365f08704d0a9a1d9d9ea108357bcf1e015fede5472c15dacf5"
    else
      url "https://github.com/carina-rs/carina/releases/download/v0.24.0/carina-0.24.0-linux-x86_64.tar.gz"
      sha256 "a8e4c408295f6cb3d0f1ecc2a8f19e685f5173077d53b07781711a03bbed0f4b"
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
