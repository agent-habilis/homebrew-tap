class AgentKnowledge < Formula
  desc "Share a folder over habilis-network with live two-way sync"
  homepage "https://github.com/agent-habilis/agent-knowledge"
  license "BUSL-1.1"
  version "0.3.0"

  # The release workflow rewrites every version and digest below, matching a
  # `sha256` line only where it directly follows its `url`. Nothing may be put
  # between the two, or that pair keeps its stale digest through the bump and
  # ships a formula that cannot verify. The zero digests are placeholders until
  # the first release writes the real ones.
  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/agent-habilis/agent-knowledge/releases/download/v#{version}/agent-knowledge-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "1cbbaf3327925408d2b7952ec8bdd9e34d6f6275d121cc7bf3e8c90d16d7be75"
    else
      url "https://github.com/agent-habilis/agent-knowledge/releases/download/v#{version}/agent-knowledge-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "dffe11f4b2e6a2a49d30b29553620c587332af7f31bd9d85b0a0be01cdda8d2d"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/agent-habilis/agent-knowledge/releases/download/v#{version}/agent-knowledge-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "12b7387c13ca9bbe442706733b40298281c0bb39eb9d246e13f5c31ac1914fe0"
    elsif Hardware::CPU.arm?
      url "https://github.com/agent-habilis/agent-knowledge/releases/download/v#{version}/agent-knowledge-v#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d52c86b759bfce51664bbbc319186b6c74e9f910c16372f65fed9d19b9065379"
    end
  end

  def install
    bin.install "agent-knowledge"
  end

  # `plug` cannot run from `install` or `post_install`: both are sandboxed with
  # no write path into `$HOME`, so it could not detect the harnesses on the
  # machine. It stays the user's step.
  def caveats
    <<~EOS
      Install the skills into every harness detected on this machine:
      ! agent-knowledge plug
    EOS
  end

  test do
    assert_match "agent-knowledge", shell_output("#{bin}/agent-knowledge --version")
  end
end
