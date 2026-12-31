class AgentTunnel < Formula
  desc "Share a folder or a local port with browsers, peer to peer"
  homepage "https://github.com/agent-habilis/agent-tunnel"
  version "0.1.8"
  license "MIT"

  # The release workflow rewrites every version and digest below, matching a
  # `sha256` line only where it directly follows its `url`. Nothing may be put
  # between the two: the bump then fails, as it checks each digest landed.
  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/agent-habilis/agent-tunnel/releases/download/v#{version}/agent-tunnel-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "a8c4ffaced7127bc9275ce0c33140e9191c0014133ba59f9846e9351fe817805"
    else
      url "https://github.com/agent-habilis/agent-tunnel/releases/download/v#{version}/agent-tunnel-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "ade1401edbeadd2606cd3b22d96a9022946742412e2839e384d6c40091b76b8f"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/agent-habilis/agent-tunnel/releases/download/v#{version}/agent-tunnel-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "76945081f7b7ed81f36fe22dd71523baf3b43584d5aeee80739484588c79ed22"
    elsif Hardware::CPU.arm?
      url "https://github.com/agent-habilis/agent-tunnel/releases/download/v#{version}/agent-tunnel-v#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "41144ce2f2f72348bc13e32898c443cec5f49f6cae98254d9a8057d7b908b643"
    end
  end

  def install
    bin.install "agent-tunnel"
  end

  # Registering the MCP server writes the agent app's config in `$HOME`, which
  # `install` and `post_install` cannot reach: both are sandboxed. It stays the
  # user's step.
  # The Linux binaries are built on Ubuntu 24.04, so they need glibc 2.39 or
  # newer: on an older distro the install works and the binary will not start.
  def caveats
    text = <<~EOS
      Let Claude Code share folders and ports through agent-tunnel:
        claude mcp add --scope user agent-tunnel -- #{opt_bin}/agent-tunnel mcp

      Other agent apps: see "agent-tunnel mcp" in the README.
    EOS
    text += "\nOn Linux, agent-tunnel needs glibc 2.39 or newer (Ubuntu 24.04, Debian 13).\n" if OS.linux?
    text
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/agent-tunnel --version")
  end
end
