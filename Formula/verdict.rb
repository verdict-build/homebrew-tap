class Verdict < Formula
  desc "Verifiable <1% noise bare-metal A/B benchmarking CLI"
  homepage "https://verdict.build"
  version "0.2.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/verdict-build/cli/releases/download/v0.2.1/verdict-darwin-arm64"
      sha256 "53a989df411a92dc8a43b5934d2fe60d679c98961903466ebe271ec64ff524a1"
    else
      url "https://github.com/verdict-build/cli/releases/download/v0.2.1/verdict-darwin-x86_64"
      sha256 "09eb42d29c90ffa6fb9a9fd02c23c0696580493e32c88a483bc1585b6fa11fcd"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/verdict-build/cli/releases/download/v0.2.1/verdict-linux-arm64"
      sha256 "b5d82ab10bcfea85e7bc6696b09af9f704a23686e64c9038e81a199b7be76f9d"
    else
      url "https://github.com/verdict-build/cli/releases/download/v0.2.1/verdict-linux-x86_64"
      sha256 "b5ae8f3c61da92c59b0a70907d7faf0570f2a5f86c4e37f145e87d07518017bf"
    end
  end

  def install
    bin.install Dir["verdict-*"].first => "verdict"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/verdict --version")
  end
end
