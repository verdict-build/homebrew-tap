class Verdict < Formula
  desc "Verifiable <1% noise bare-metal A/B benchmarking CLI"
  homepage "https://verdict.build"
  version "0.1.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/verdict-build/cli/releases/download/v0.1.2/verdict-darwin-arm64"
      sha256 "a17148aec3fa2fa2306017c8aabc83b08bdda1e7ed49ae688c64978be3bb9fe6"
    else
      url "https://github.com/verdict-build/cli/releases/download/v0.1.2/verdict-darwin-x86_64"
      sha256 "aa0ac291e1246931b28dbe3ee2a2c8beafff40b4287d4132a49dde7d3627bf2b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/verdict-build/cli/releases/download/v0.1.2/verdict-linux-arm64"
      sha256 "741adf8d3db1169117b9d5f785945d759de657c17d6daec5f9dc8f7ed8ceb672"
    else
      url "https://github.com/verdict-build/cli/releases/download/v0.1.2/verdict-linux-x86_64"
      sha256 "2532b23e5b2f59a7343f7503c04faf37486078923fdf232beac2e4cce921bc95"
    end
  end

  def install
    bin.install Dir["verdict-*"].first => "verdict"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/verdict --version")
  end
end
