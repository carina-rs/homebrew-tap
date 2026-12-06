# Homebrew formula template for Carina
# This template is used by the release workflow to generate the actual formula.
# Placeholders: 0.17.0, 189918fa7c795926f5abd62fdbca5f9ce0c7c11bfb993d21d5ed4abfd6d880a8, 08d0394d3cc54c903378106a94b305f5719923bec505f1bb660bf53d698b9a4d, 1d6207d3bb7eaacc603dd5ce70ba55052e72ccc4011b9db6f2058baf99bde0d7, ca1d4e70bdc2d7bb67e2d9691e62216352201f5f6e1e708c6f98d634aca99027

class Carina < Formula
  desc "A functional infrastructure management tool"
  homepage "https://github.com/carina-rs/carina"
  version "0.17.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/carina-rs/carina/releases/download/v0.17.0/carina-0.17.0-macos-aarch64.tar.gz"
      sha256 "189918fa7c795926f5abd62fdbca5f9ce0c7c11bfb993d21d5ed4abfd6d880a8"
    else
      url "https://github.com/carina-rs/carina/releases/download/v0.17.0/carina-0.17.0-macos-x86_64.tar.gz"
      sha256 "08d0394d3cc54c903378106a94b305f5719923bec505f1bb660bf53d698b9a4d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/carina-rs/carina/releases/download/v0.17.0/carina-0.17.0-linux-aarch64.tar.gz"
      sha256 "1d6207d3bb7eaacc603dd5ce70ba55052e72ccc4011b9db6f2058baf99bde0d7"
    else
      url "https://github.com/carina-rs/carina/releases/download/v0.17.0/carina-0.17.0-linux-x86_64.tar.gz"
      sha256 "ca1d4e70bdc2d7bb67e2d9691e62216352201f5f6e1e708c6f98d634aca99027"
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
