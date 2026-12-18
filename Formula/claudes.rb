class Claudes < Formula
  desc "Manage Claude Code sessions: list, pin, restart, pause, and resume"
  homepage "https://github.com/uvw/claudes"
  version "0.11.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/uvw/claudes/releases/download/v0.11.1/claudes_0.11.1_darwin_arm64.tar.gz"
      sha256 "c3044770125bedd4cff1d2f257994203db22b14849fe8154e32bdb5af13ac4bb"
    end
    on_intel do
      url "https://github.com/uvw/claudes/releases/download/v0.11.1/claudes_0.11.1_darwin_amd64.tar.gz"
      sha256 "76f8559f1c828342693f966090b242d2e13715768cb19265879182d34b57dbc2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uvw/claudes/releases/download/v0.11.1/claudes_0.11.1_linux_arm64.tar.gz"
      sha256 "d062f70289e47fdfc1f85aaa5b1be580370d0ca7af2167013ebfa549d670af0e"
    end
    on_intel do
      url "https://github.com/uvw/claudes/releases/download/v0.11.1/claudes_0.11.1_linux_amd64.tar.gz"
      sha256 "644603f509d22b5d89046cec1f9a5a4d576e6aef0cc3241ae6a87b5f8cfb200e"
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
