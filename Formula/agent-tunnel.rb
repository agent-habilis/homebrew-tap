class AgentTunnel < Formula
  desc "Share a folder or a local port with browsers, peer to peer"
  homepage "https://github.com/agent-habilis/agent-tunnel"
  version "0.1.10"
  license "MIT"

  # The release workflow rewrites every version and digest below, matching a
  # `sha256` line only where it directly follows its `url`. Nothing may be put
  # between the two: the bump then fails, as it checks each digest landed.
  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/agent-habilis/agent-tunnel/releases/download/v#{version}/agent-tunnel-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "8b732474888c25ef98640317f577c579b47887933e9a9b2841889e7e21d42541"
    else
      url "https://github.com/agent-habilis/agent-tunnel/releases/download/v#{version}/agent-tunnel-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "9b927ba0e6b408beb85e0e31e7a72b42bc1fe8690c28bf4dd7ec1b35f5c029fa"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/agent-habilis/agent-tunnel/releases/download/v#{version}/agent-tunnel-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f6276e40d88fecd9958735c8e548822e1bfd9b8dfcbf72bd5df88bd1c70e52e3"
    elsif Hardware::CPU.arm?
      url "https://github.com/agent-habilis/agent-tunnel/releases/download/v#{version}/agent-tunnel-v#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "559b3ab2567d2f92fc04f0827e58e80feee5e749460fe8c0639722b2ae5b8d4d"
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
