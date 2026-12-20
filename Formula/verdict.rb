class Verdict < Formula
  desc "Verifiable <1% noise bare-metal A/B benchmarking CLI"
  homepage "https://verdict.build"
  version "0.2.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/verdict-build/cli/releases/download/v0.2.0/verdict-darwin-arm64"
      sha256 "11dffc9552ee2a8ad7821e2b3ae8649e2a836d3c8ed4388e87ee8cbf04c0d802"
    else
      url "https://github.com/verdict-build/cli/releases/download/v0.2.0/verdict-darwin-x86_64"
      sha256 "4f31579073cf72b37fcc5c65c5453fe1e6e07e5cce67e2797e4ac1984ab6d9c9"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/verdict-build/cli/releases/download/v0.2.0/verdict-linux-arm64"
      sha256 "17710fa8dfbcf2116a8d1e54c9ae15db9ac6aba67deed56d7f1770b3932c87a7"
    else
      url "https://github.com/verdict-build/cli/releases/download/v0.2.0/verdict-linux-x86_64"
      sha256 "afff9fbba48dc33f1b6bb5506ea1a3e8b5a5eb5b56a3f2847e8fa58560240a53"
    end
  end

  def install
    bin.install Dir["verdict-*"].first => "verdict"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/verdict --version")
  end
end
