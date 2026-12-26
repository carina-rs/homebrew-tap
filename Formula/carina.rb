# Homebrew formula template for Carina
# This template is used by the release workflow to generate the actual formula.
# Placeholders: 0.23.1, 448288d8f199c017ba4e84fec8cb440eadba2f7eaf694d9ec40866fc3637cd32, 88cd5ccc385239653071104f3382e9352e1e61b30e033761b72e540eb4914567, d7d7cdcd3114cac6c9e69cf5d4aff6cc4d19fdc2bd00ac2d19257a22334f57d7, ef3b3e3e92cb4608a66380ed73d2e6b746677e8b4e5d0fc6e7595561b8909341

class Carina < Formula
  desc "A functional infrastructure management tool"
  homepage "https://github.com/carina-rs/carina"
  version "0.23.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/carina-rs/carina/releases/download/v0.23.1/carina-0.23.1-macos-aarch64.tar.gz"
      sha256 "448288d8f199c017ba4e84fec8cb440eadba2f7eaf694d9ec40866fc3637cd32"
    else
      url "https://github.com/carina-rs/carina/releases/download/v0.23.1/carina-0.23.1-macos-x86_64.tar.gz"
      sha256 "88cd5ccc385239653071104f3382e9352e1e61b30e033761b72e540eb4914567"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/carina-rs/carina/releases/download/v0.23.1/carina-0.23.1-linux-aarch64.tar.gz"
      sha256 "d7d7cdcd3114cac6c9e69cf5d4aff6cc4d19fdc2bd00ac2d19257a22334f57d7"
    else
      url "https://github.com/carina-rs/carina/releases/download/v0.23.1/carina-0.23.1-linux-x86_64.tar.gz"
      sha256 "ef3b3e3e92cb4608a66380ed73d2e6b746677e8b4e5d0fc6e7595561b8909341"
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
