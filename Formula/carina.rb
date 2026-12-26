# Homebrew formula template for Carina
# This template is used by the release workflow to generate the actual formula.
# Placeholders: 0.23.0, 6eddf8dcecd32565504c30184478ce64fee90f363e8d5155600b7e56fae82d62, b9827c5fb9c093e9a30f1fa00dffffbefe69c292429d11ec5977c487cbd49d78, 6d191556f6f3849a728ce6343dfc2a5521933bc5de322322f0ef6cd5bb238f1a, d427f5a96606fe9f4674228e1ee34bbf32942959cd902e2d1d7871343f001095

class Carina < Formula
  desc "A functional infrastructure management tool"
  homepage "https://github.com/carina-rs/carina"
  version "0.23.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/carina-rs/carina/releases/download/v0.23.0/carina-0.23.0-macos-aarch64.tar.gz"
      sha256 "6eddf8dcecd32565504c30184478ce64fee90f363e8d5155600b7e56fae82d62"
    else
      url "https://github.com/carina-rs/carina/releases/download/v0.23.0/carina-0.23.0-macos-x86_64.tar.gz"
      sha256 "b9827c5fb9c093e9a30f1fa00dffffbefe69c292429d11ec5977c487cbd49d78"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/carina-rs/carina/releases/download/v0.23.0/carina-0.23.0-linux-aarch64.tar.gz"
      sha256 "6d191556f6f3849a728ce6343dfc2a5521933bc5de322322f0ef6cd5bb238f1a"
    else
      url "https://github.com/carina-rs/carina/releases/download/v0.23.0/carina-0.23.0-linux-x86_64.tar.gz"
      sha256 "d427f5a96606fe9f4674228e1ee34bbf32942959cd902e2d1d7871343f001095"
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
