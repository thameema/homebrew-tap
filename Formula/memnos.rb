class Memnos < Formula
  desc "Shared memory and live cross-harness coordination for coding agents"
  homepage "https://memnos.net"
  version "0.3.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/thameema/memnos/releases/download/v0.3.0/memnos-darwin-arm64.tar.gz"
      sha256 "f9cbc4d9808d4170c6e47faa8b075dd976c08837cfe64223280b211edd60282a"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/thameema/memnos/releases/download/v0.3.0/memnos-linux-amd64.tar.gz"
      sha256 "1811e0186b3459d92c03ddc73be7d369ccf9879db7402df1dd73b9f70ebf218a"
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
