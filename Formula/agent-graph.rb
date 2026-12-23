class AgentGraph < Formula
  desc "find, print, and draw graphs of agents"
  homepage "https://github.com/agent-habilis/agent-graph"
  license "MIT"
  version "0.4.0"

  # The release workflow rewrites every version and digest below, matching a
  # `sha256` line only where it directly follows its `url`. Nothing may be put
  # between the two, or that pair keeps its stale digest through the bump and
  # ships a formula that cannot verify.
  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/agent-habilis/agent-graph/releases/download/v#{version}/agent-graph-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "0a883a5f5827f82e52da5acc116479838be4aa801e6b5493409b672e5fdbec05"
    else
      url "https://github.com/agent-habilis/agent-graph/releases/download/v#{version}/agent-graph-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "fcebb05bfee1478cd82897de3947fd8e8e2a9f96ba2598daad062e7aa45a2f9e"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/agent-habilis/agent-graph/releases/download/v#{version}/agent-graph-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8984d450e27016d0e0d1503733ed78fbd63c3d4caf0ece01e26e4412d225bd79"
    elsif Hardware::CPU.arm?
      url "https://github.com/agent-habilis/agent-graph/releases/download/v#{version}/agent-graph-v#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "52ede514ef94a86a1f8a0bb635d611aadb53b74981936a327a629010eba8a1ad"
    end
  end

  def install
    bin.install "agent-graph"
  end

  # `plug` cannot run from `install` or `post_install`: both are sandboxed with
  # `deny_read_home` and no write path into `$HOME`, so it could not even detect
  # which harnesses are on the machine. It stays the user's step.
  def caveats
    <<~EOS
      Install the skills into every agent detected on this machine:
      ! agent-graph plug
    EOS
  end

  test do
    assert_match "agent-graph", shell_output("#{bin}/agent-graph --version")
  end
end
