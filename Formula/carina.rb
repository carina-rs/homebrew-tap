# Homebrew formula template for Carina
# This template is used by the release workflow to generate the actual formula.
# Placeholders: 0.21.0, 4e676cd8ac676bd46be8d73bc5c2818d377f515aa0f23185b04fb69b696f36e1, 5d814e5c90eaa4f33f7a6b7ffa98dbe54097e952a210e17ece8415ddf784ae90, 478ffe873d482ed16f239266eebace0630cc10c86429d390522310965a0e052f, 0bab4300dd8fd3757363e658a76e4580c7b276247f70bfee40b45e06e28ea946

class Carina < Formula
  desc "A functional infrastructure management tool"
  homepage "https://github.com/carina-rs/carina"
  version "0.21.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/carina-rs/carina/releases/download/v0.21.0/carina-0.21.0-macos-aarch64.tar.gz"
      sha256 "4e676cd8ac676bd46be8d73bc5c2818d377f515aa0f23185b04fb69b696f36e1"
    else
      url "https://github.com/carina-rs/carina/releases/download/v0.21.0/carina-0.21.0-macos-x86_64.tar.gz"
      sha256 "5d814e5c90eaa4f33f7a6b7ffa98dbe54097e952a210e17ece8415ddf784ae90"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/carina-rs/carina/releases/download/v0.21.0/carina-0.21.0-linux-aarch64.tar.gz"
      sha256 "478ffe873d482ed16f239266eebace0630cc10c86429d390522310965a0e052f"
    else
      url "https://github.com/carina-rs/carina/releases/download/v0.21.0/carina-0.21.0-linux-x86_64.tar.gz"
      sha256 "0bab4300dd8fd3757363e658a76e4580c7b276247f70bfee40b45e06e28ea946"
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
