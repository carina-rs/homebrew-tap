# Homebrew formula template for Carina
# This template is used by the release workflow to generate the actual formula.
# Placeholders: 0.22.0, 73f73776ed0dc40ca497f95da72052071db2c4a15cb3ce40bbda1e4c9e64391e, be9c312af4345c5f478191fad5eb95871be78b38edb2a71b1e97c0e17079e0c6, f6d093d8c2c57c8f0a4f79bdbbc5da8d3cf7942bbb8cd344b793f0cb0aa8463f, 8ce5e15feea9619b90b93162bbb6d6de6f3ab8c5cd67655be063803a05f0ae41

class Carina < Formula
  desc "A functional infrastructure management tool"
  homepage "https://github.com/carina-rs/carina"
  version "0.22.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/carina-rs/carina/releases/download/v0.22.0/carina-0.22.0-macos-aarch64.tar.gz"
      sha256 "73f73776ed0dc40ca497f95da72052071db2c4a15cb3ce40bbda1e4c9e64391e"
    else
      url "https://github.com/carina-rs/carina/releases/download/v0.22.0/carina-0.22.0-macos-x86_64.tar.gz"
      sha256 "be9c312af4345c5f478191fad5eb95871be78b38edb2a71b1e97c0e17079e0c6"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/carina-rs/carina/releases/download/v0.22.0/carina-0.22.0-linux-aarch64.tar.gz"
      sha256 "f6d093d8c2c57c8f0a4f79bdbbc5da8d3cf7942bbb8cd344b793f0cb0aa8463f"
    else
      url "https://github.com/carina-rs/carina/releases/download/v0.22.0/carina-0.22.0-linux-x86_64.tar.gz"
      sha256 "8ce5e15feea9619b90b93162bbb6d6de6f3ab8c5cd67655be063803a05f0ae41"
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
