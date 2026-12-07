class AgentKnowledge < Formula
  desc "Share a folder over habilis-network with live two-way sync"
  homepage "https://github.com/agent-habilis/agent-knowledge"
  license "BUSL-1.1"
  version "0.2.0"

  # The release workflow rewrites every version and digest below, matching a
  # `sha256` line only where it directly follows its `url`. Nothing may be put
  # between the two, or that pair keeps its stale digest through the bump and
  # ships a formula that cannot verify. The zero digests are placeholders until
  # the first release writes the real ones.
  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/agent-habilis/agent-knowledge/releases/download/v#{version}/agent-knowledge-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "4f9c5d6b30b577f8fa1e0d758c593c17a4179593d6f668284aea35063f65d280"
    else
      url "https://github.com/agent-habilis/agent-knowledge/releases/download/v#{version}/agent-knowledge-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "40e569db9040cd813ae4fe2cc0a98d7aae55e88bb88db63de22ea63b5e1ba8df"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/agent-habilis/agent-knowledge/releases/download/v#{version}/agent-knowledge-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "319434c9b147934bac0bb38acff04f8944d8fc8718a00f39071fe6d7699e765f"
    elsif Hardware::CPU.arm?
      url "https://github.com/agent-habilis/agent-knowledge/releases/download/v#{version}/agent-knowledge-v#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2e4142827b0657ae7fa9e4934938dabb71157a2df6312613480998f36e293aff"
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
