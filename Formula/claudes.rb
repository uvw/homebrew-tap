class Claudes < Formula
  desc "Manage Claude Code sessions: list, pin, restart, pause, and resume"
  homepage "https://github.com/uvw/claudes"
  version "0.11.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/uvw/claudes/releases/download/v0.11.0/claudes_0.11.0_darwin_arm64.tar.gz"
      sha256 "511e027527f36f0f45a632b3260a67bd7e4e33ba3f1463523f43fbdbaabb5857"
    end
    on_intel do
      url "https://github.com/uvw/claudes/releases/download/v0.11.0/claudes_0.11.0_darwin_amd64.tar.gz"
      sha256 "6997b08ad8a88a8d0ad16734d8a125eb0206c6260a80b34b7c0df6a4fecacd34"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uvw/claudes/releases/download/v0.11.0/claudes_0.11.0_linux_arm64.tar.gz"
      sha256 "b90ef662d1d56c97066e6f2cedea864bdecd2aee7765ad1632be4a0a18216753"
    end
    on_intel do
      url "https://github.com/uvw/claudes/releases/download/v0.11.0/claudes_0.11.0_linux_amd64.tar.gz"
      sha256 "1ffd4d2978ec268077352cf6850b5378194a1e72aa19749f8424e9b5289ad6b5"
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
