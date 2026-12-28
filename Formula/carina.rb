# Homebrew formula template for Carina
# This template is used by the release workflow to generate the actual formula.
# Placeholders: 0.25.0, fb90e7c2541433bda256c8b07023684504dc06f8da2649b620f2047364d93b4a, f9cd3bd7d61310662b62adc91e9ea5328008ec54bd997b1b700a59933446302a, 3c580fe13dcdb903b7d1a865b7d08a533c12d24669643ca13bec0404fa554380, c62da53b864ef4200a38ea4624ecba47896c46ecdcee3c2f9ce82a5541682af0

class Carina < Formula
  desc "A functional infrastructure management tool"
  homepage "https://github.com/carina-rs/carina"
  version "0.25.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/carina-rs/carina/releases/download/v0.25.0/carina-0.25.0-macos-aarch64.tar.gz"
      sha256 "fb90e7c2541433bda256c8b07023684504dc06f8da2649b620f2047364d93b4a"
    else
      url "https://github.com/carina-rs/carina/releases/download/v0.25.0/carina-0.25.0-macos-x86_64.tar.gz"
      sha256 "f9cd3bd7d61310662b62adc91e9ea5328008ec54bd997b1b700a59933446302a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/carina-rs/carina/releases/download/v0.25.0/carina-0.25.0-linux-aarch64.tar.gz"
      sha256 "3c580fe13dcdb903b7d1a865b7d08a533c12d24669643ca13bec0404fa554380"
    else
      url "https://github.com/carina-rs/carina/releases/download/v0.25.0/carina-0.25.0-linux-x86_64.tar.gz"
      sha256 "c62da53b864ef4200a38ea4624ecba47896c46ecdcee3c2f9ce82a5541682af0"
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
