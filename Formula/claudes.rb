class Claudes < Formula
  desc "Manage Claude Code sessions: list, pin, restart, pause, and resume"
  homepage "https://github.com/uvw/claudes"
  version "0.10.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/uvw/claudes/releases/download/v0.10.0/claudes_0.10.0_darwin_arm64.tar.gz"
      sha256 "fb66c0dddb32aea033f84d373c41d881242fd43ea302621c206af1a7d91e9d2c"
    end
    on_intel do
      url "https://github.com/uvw/claudes/releases/download/v0.10.0/claudes_0.10.0_darwin_amd64.tar.gz"
      sha256 "bf83cb46c3c3f886ad08008833800b3612bfcbb403046485aabb09bd86d0ba3d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uvw/claudes/releases/download/v0.10.0/claudes_0.10.0_linux_arm64.tar.gz"
      sha256 "f0d1564eae86c7f75c64b4f78b29f2d440dc5d89ffc66295267adb10e406d72a"
    end
    on_intel do
      url "https://github.com/uvw/claudes/releases/download/v0.10.0/claudes_0.10.0_linux_amd64.tar.gz"
      sha256 "c0be51ac84fcf5b5233da10188a4a912263aceccbf303cdb54272799369cb9ed"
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
