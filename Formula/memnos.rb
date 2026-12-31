class Memnos < Formula
  desc "Shared memory and live cross-harness coordination for coding agents"
  homepage "https://memnos.net"
  version "0.3.4"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/thameema/memnos/releases/download/v0.3.4/memnos-darwin-arm64.tar.gz"
      sha256 "ad9aab62f2e3d5b892e15d189d5e627479d8929f89931eee20777a2cb84d2512"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/thameema/memnos/releases/download/v0.3.4/memnos-linux-amd64.tar.gz"
      sha256 "fc4ac9de21827a011c65816f9dacdd59f8d8ee5d06f2edac830d9c1f953ec54f"
    end
  end

  def install
    bin.install "memnos"
    bin.install "memnos-desktop" if File.exist?("memnos-desktop")
  end

  def caveats
    <<~EOS
      To set up Memnos and wire your AI harnesses (Claude Code, Codex, Gemini, Cursor):
        memnos setup
        memnos agent-setup all --namespace auto

      To install the macOS Desktop app (MEMNOS.app):
        memnos app --install
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/memnos --version")
  end
end
