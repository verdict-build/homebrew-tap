class Verdict < Formula
  desc "Verifiable <1% noise bare-metal A/B benchmarking CLI"
  homepage "https://verdict.build"
  version "0.3.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/verdict-build/cli/releases/download/v0.3.0/verdict-darwin-arm64"
      sha256 "5acf83ff2fd7cb026d7d410d23fb1ac93d22d90065d51b16745b789d337a7584"
    else
      url "https://github.com/verdict-build/cli/releases/download/v0.3.0/verdict-darwin-x86_64"
      sha256 "7c76d99e4cb62bccb1c859f0effd2fe89916df604ef2f370a991f1b7a1b172e4"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/verdict-build/cli/releases/download/v0.3.0/verdict-linux-arm64"
      sha256 "b12da2a0b9624b2730bed17605850890e86ae29aed488f77bcae72f04cba6b9f"
    else
      url "https://github.com/verdict-build/cli/releases/download/v0.3.0/verdict-linux-x86_64"
      sha256 "98d93988c07942c47e4e7bf675aba7d3af998d121e40e0810c4e22292fb59ca8"
    end
  end

  def install
    bin.install Dir["verdict-*"].first => "verdict"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/verdict --version")
  end
end
