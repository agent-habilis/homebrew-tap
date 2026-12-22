class AgentTunnel < Formula
  desc "Share a folder or a local port with browsers, peer to peer"
  homepage "https://github.com/agent-habilis/agent-tunnel"
  version "0.1.1"
  license "MIT"

  # The release workflow rewrites every version and digest below, matching a
  # `sha256` line only where it directly follows its `url`. Nothing may be put
  # between the two: the bump then fails, as it checks each digest landed.
  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/agent-habilis/agent-tunnel/releases/download/v#{version}/agent-tunnel-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "fa5955e45100c07910ceaff2bfacf8b65b26a284c2dd2f49047e8e620889f9b3"
    else
      url "https://github.com/agent-habilis/agent-tunnel/releases/download/v#{version}/agent-tunnel-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "aa663698a3bd9db78da7347df5c665d4b3c4d77f81118c10b7c52a44faeb0069"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/agent-habilis/agent-tunnel/releases/download/v#{version}/agent-tunnel-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1404174e9e13fc11ee4ab867ab7aacf2843e1f815990d473d9c8b2190e22fee6"
    elsif Hardware::CPU.arm?
      url "https://github.com/agent-habilis/agent-tunnel/releases/download/v#{version}/agent-tunnel-v#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "35882f0bddbb1eb1e1ef9f73261f98699db658103fd8679caf33d52507b07d3e"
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
