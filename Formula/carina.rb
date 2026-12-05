# Homebrew formula template for Carina
# This template is used by the release workflow to generate the actual formula.
# Placeholders: 0.16.0, c2855424da59733a6e766991f3a1f20052fff410a14d4841c6b7786ede5cd821, 02e7aeb65c123d52a6e01824d5eafcd2a6b8d5e8b364f2e796b8d0e8fb004a01, 90d6af5814472f0a9609e0a8361c1e7dbfcbf28bdbdf5f25b16fb3a2303ec400, 176e65c6cf54149544d69556e1058eedcb92beefbf79ceb3310a719769b5c32e

class Carina < Formula
  desc "A functional infrastructure management tool"
  homepage "https://github.com/carina-rs/carina"
  version "0.16.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/carina-rs/carina/releases/download/v0.16.0/carina-0.16.0-macos-aarch64.tar.gz"
      sha256 "c2855424da59733a6e766991f3a1f20052fff410a14d4841c6b7786ede5cd821"
    else
      url "https://github.com/carina-rs/carina/releases/download/v0.16.0/carina-0.16.0-macos-x86_64.tar.gz"
      sha256 "02e7aeb65c123d52a6e01824d5eafcd2a6b8d5e8b364f2e796b8d0e8fb004a01"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/carina-rs/carina/releases/download/v0.16.0/carina-0.16.0-linux-aarch64.tar.gz"
      sha256 "90d6af5814472f0a9609e0a8361c1e7dbfcbf28bdbdf5f25b16fb3a2303ec400"
    else
      url "https://github.com/carina-rs/carina/releases/download/v0.16.0/carina-0.16.0-linux-x86_64.tar.gz"
      sha256 "176e65c6cf54149544d69556e1058eedcb92beefbf79ceb3310a719769b5c32e"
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
