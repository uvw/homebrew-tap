class Claudes < Formula
  desc "Manage Claude Code sessions: list, pin, restart, pause, and resume"
  homepage "https://github.com/uvw/claudes"
  version "0.13.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/uvw/claudes/releases/download/v0.13.0/claudes_0.13.0_darwin_arm64.tar.gz"
      sha256 "b530015d24c45943013a8abdfda5938a0dd11ad9075a681d0d3528b5752caaab"
    end
    on_intel do
      url "https://github.com/uvw/claudes/releases/download/v0.13.0/claudes_0.13.0_darwin_amd64.tar.gz"
      sha256 "875af68b5b410a64fe4b916dd7a10d8470adc56f2787c0ca3f70d33add614db3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uvw/claudes/releases/download/v0.13.0/claudes_0.13.0_linux_arm64.tar.gz"
      sha256 "89f0d5eae423f36749fbfbf9a0aabde465061503b30bd555e8888e37f64e9094"
    end
    on_intel do
      url "https://github.com/uvw/claudes/releases/download/v0.13.0/claudes_0.13.0_linux_amd64.tar.gz"
      sha256 "340e0491963b5ffa09073e8c8e32793de9ce5dd83ec920e598f2caef34ceb8a9"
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
