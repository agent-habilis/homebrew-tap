class AgentTunnel < Formula
  desc "Share a folder or a local port with browsers, peer to peer"
  homepage "https://github.com/agent-habilis/agent-tunnel"
  version "0.1.3"
  license "MIT"

  # The release workflow rewrites every version and digest below, matching a
  # `sha256` line only where it directly follows its `url`. Nothing may be put
  # between the two: the bump then fails, as it checks each digest landed.
  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/agent-habilis/agent-tunnel/releases/download/v#{version}/agent-tunnel-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "3ca79a43ec4ca4e3a4925dfb2b69e191d0fc8f2233a3e1265e2a743ccfbddd8b"
    else
      url "https://github.com/agent-habilis/agent-tunnel/releases/download/v#{version}/agent-tunnel-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "e84a61e3cfb0e07beb57cbed3b84bd0cfc43b3e2bda9908539fb5ec7c8c28430"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/agent-habilis/agent-tunnel/releases/download/v#{version}/agent-tunnel-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c9d354d0b522d342794fb9c2a7c10284dacc606b5202a1b7e414df319d58cee3"
    elsif Hardware::CPU.arm?
      url "https://github.com/agent-habilis/agent-tunnel/releases/download/v#{version}/agent-tunnel-v#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "40a2a14b3c0b015df52ba17267f4ef3d80f0e16ae3f3881f5a25c1048f496577"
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
