class Claudes < Formula
  desc "Manage Claude Code sessions: list, pin, restart, pause, and resume"
  homepage "https://github.com/uvw/claudes"
  version "0.10.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/uvw/claudes/releases/download/v0.10.1/claudes_0.10.1_darwin_arm64.tar.gz"
      sha256 "31d208e77ef00990f356a1979bde93e802985ef575c36c32cce1477d7175df93"
    end
    on_intel do
      url "https://github.com/uvw/claudes/releases/download/v0.10.1/claudes_0.10.1_darwin_amd64.tar.gz"
      sha256 "f8a7f6a206feacc4b48995aea5491a1df41572529260aa691fe64929b1218b82"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uvw/claudes/releases/download/v0.10.1/claudes_0.10.1_linux_arm64.tar.gz"
      sha256 "1b0affc4a5602b5691aac3aad36168c5bfc7f079c625a64ad886c021f66f6c34"
    end
    on_intel do
      url "https://github.com/uvw/claudes/releases/download/v0.10.1/claudes_0.10.1_linux_amd64.tar.gz"
      sha256 "34984e9627063229d122f64116c7894cc2a7dc260e853b632b74b0475334e86e"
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
