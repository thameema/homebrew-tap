class Memnos < Formula
  desc "Shared memory and live cross-harness coordination for coding agents"
  homepage "https://memnos.net"
  version "0.3.3"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/thameema/memnos/releases/download/v0.3.3/memnos-darwin-arm64.tar.gz"
      sha256 "6f75d19c79855096abc2a0e011b8e71b55cf3f1f5fc12a9f502d421c9dfc59a7"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/thameema/memnos/releases/download/v0.3.3/memnos-linux-amd64.tar.gz"
      sha256 "01f108598753789fa85bbc724111fbc31e016a0f11403cf5a885b4019b5ef8f3"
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
