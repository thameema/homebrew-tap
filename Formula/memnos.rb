class Memnos < Formula
  desc "Shared memory and live cross-harness coordination for coding agents"
  homepage "https://memnos.net"
  version "0.3.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/thameema/memnos/releases/download/v0.3.2/memnos-darwin-arm64.tar.gz"
      sha256 "16c80ed9b9fe0a734b70812f6f7f15a00f8295899ef63d7f15e8c34611e7b8b6"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/thameema/memnos/releases/download/v0.3.2/memnos-linux-amd64.tar.gz"
      sha256 "21fdc70e00efe2f7a599b372a86931b60204d116ae2df06851ff3613fb18e56c"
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
