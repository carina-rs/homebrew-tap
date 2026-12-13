# Homebrew formula template for Carina
# This template is used by the release workflow to generate the actual formula.
# Placeholders: 0.19.0, 0f20e99c3995587bd056d4f08735b3ad9d4869d59118d6b881889110b7d66346, 8e5ee7893e31188ea8cfd6b3e9e46be82c392f90e9a584781aab0e0c7cbd0e5e, 2a802366f50f6605c38042837c1b4f4316968fd845a444dde3df58e57f289429, 503df4ba8b4f96951142fd5e2ec9b4416f6826e428b44043e2cc6988c74fbb85

class Carina < Formula
  desc "A functional infrastructure management tool"
  homepage "https://github.com/carina-rs/carina"
  version "0.19.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/carina-rs/carina/releases/download/v0.19.0/carina-0.19.0-macos-aarch64.tar.gz"
      sha256 "0f20e99c3995587bd056d4f08735b3ad9d4869d59118d6b881889110b7d66346"
    else
      url "https://github.com/carina-rs/carina/releases/download/v0.19.0/carina-0.19.0-macos-x86_64.tar.gz"
      sha256 "8e5ee7893e31188ea8cfd6b3e9e46be82c392f90e9a584781aab0e0c7cbd0e5e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/carina-rs/carina/releases/download/v0.19.0/carina-0.19.0-linux-aarch64.tar.gz"
      sha256 "2a802366f50f6605c38042837c1b4f4316968fd845a444dde3df58e57f289429"
    else
      url "https://github.com/carina-rs/carina/releases/download/v0.19.0/carina-0.19.0-linux-x86_64.tar.gz"
      sha256 "503df4ba8b4f96951142fd5e2ec9b4416f6826e428b44043e2cc6988c74fbb85"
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
