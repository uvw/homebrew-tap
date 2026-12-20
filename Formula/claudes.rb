class Claudes < Formula
  desc "Manage Claude Code sessions: list, pin, restart, pause, and resume"
  homepage "https://github.com/uvw/claudes"
  version "0.12.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/uvw/claudes/releases/download/v0.12.0/claudes_0.12.0_darwin_arm64.tar.gz"
      sha256 "f8bd28d96672cf45928b4131945f0955a4cc4e73edc693a67551aa3e5c6083ea"
    end
    on_intel do
      url "https://github.com/uvw/claudes/releases/download/v0.12.0/claudes_0.12.0_darwin_amd64.tar.gz"
      sha256 "4b1277cd082eac15b9c16e75f3fd2bebbed0fe97d046978eeb90966bc86f7cc5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uvw/claudes/releases/download/v0.12.0/claudes_0.12.0_linux_arm64.tar.gz"
      sha256 "05d3b65666493c937f2b2735f848ba59733504cb932af2a4fd6b85379a85c3e5"
    end
    on_intel do
      url "https://github.com/uvw/claudes/releases/download/v0.12.0/claudes_0.12.0_linux_amd64.tar.gz"
      sha256 "522ec920ddbee523ed9da30c1aad5a994980ef546e2124901fac4fb6491b9e95"
    end
  end

  def install
    bin.install "claudes"
    generate_completions_from_executable(bin/"claudes", "completion")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/claudes --version")
  end
end
