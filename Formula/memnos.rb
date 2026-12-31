class Memnos < Formula
  desc "Shared memory and live cross-harness coordination for coding agents"
  homepage "https://memnos.net"
  version "0.3.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/thameema/memnos/releases/download/v0.3.1/memnos-darwin-arm64.tar.gz"
      sha256 "4b2cc95a2d5e0973215796f90bbe2123406484e6bce7f6e20db4b508ce824e09"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/thameema/memnos/releases/download/v0.3.1/memnos-linux-amd64.tar.gz"
      sha256 "6993f9b5a896587697cd775245823c40f17f56f756a9fb92519eb396205b2f56"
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
