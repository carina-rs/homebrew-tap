# Homebrew formula template for Carina
# This template is used by the release workflow to generate the actual formula.
# Placeholders: 0.20.0, 0a1762f4b685758d9a2039fe279e9b5b3bbe633bd4cbd1d6f4f64e69dc5383d6, b6ae91da9bcc1cdf4c29e762f912b4f9172481465fb00cb1d38be15f2946514a, ac0f599e79d1380c1701b9e2b720a136f8b6200282af3c2303291afe44d82af5, 966a6628f5a6e5a3b23049e0812992dc96de12340d709e5ea47c431e0b7336ac

class Carina < Formula
  desc "A functional infrastructure management tool"
  homepage "https://github.com/carina-rs/carina"
  version "0.20.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/carina-rs/carina/releases/download/v0.20.0/carina-0.20.0-macos-aarch64.tar.gz"
      sha256 "0a1762f4b685758d9a2039fe279e9b5b3bbe633bd4cbd1d6f4f64e69dc5383d6"
    else
      url "https://github.com/carina-rs/carina/releases/download/v0.20.0/carina-0.20.0-macos-x86_64.tar.gz"
      sha256 "b6ae91da9bcc1cdf4c29e762f912b4f9172481465fb00cb1d38be15f2946514a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/carina-rs/carina/releases/download/v0.20.0/carina-0.20.0-linux-aarch64.tar.gz"
      sha256 "ac0f599e79d1380c1701b9e2b720a136f8b6200282af3c2303291afe44d82af5"
    else
      url "https://github.com/carina-rs/carina/releases/download/v0.20.0/carina-0.20.0-linux-x86_64.tar.gz"
      sha256 "966a6628f5a6e5a3b23049e0812992dc96de12340d709e5ea47c431e0b7336ac"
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
