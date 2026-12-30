class AgentTunnel < Formula
  desc "Share a folder or a local port with browsers, peer to peer"
  homepage "https://github.com/agent-habilis/agent-tunnel"
  version "0.1.7"
  license "MIT"

  # The release workflow rewrites every version and digest below, matching a
  # `sha256` line only where it directly follows its `url`. Nothing may be put
  # between the two: the bump then fails, as it checks each digest landed.
  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/agent-habilis/agent-tunnel/releases/download/v#{version}/agent-tunnel-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "f675096d6e3ce81753ef3cfa9981e5e74d6f5d9e71468c7c4e187481b48a92ee"
    else
      url "https://github.com/agent-habilis/agent-tunnel/releases/download/v#{version}/agent-tunnel-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "d6fa5697a71c9c4b727ec2b46d77f28bdcf40ae7b34c152646e3fa10228e9cfc"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/agent-habilis/agent-tunnel/releases/download/v#{version}/agent-tunnel-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "038693c8deda1baa9407f4ec1b4ee2f04a35812af75b78e905815c2843234abb"
    elsif Hardware::CPU.arm?
      url "https://github.com/agent-habilis/agent-tunnel/releases/download/v#{version}/agent-tunnel-v#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1f0010eaff2a67ec8c5f8871d105aeedd99cf78f8420bc67f69a151ac6c53c93"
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
