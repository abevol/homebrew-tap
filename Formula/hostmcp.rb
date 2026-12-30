class Hostmcp < Formula
  desc "Single-binary host MCP server for files, search, shell, tunnels, and desktop."
  homepage "https://github.com/abevol/hostmcp"
  version "0.1.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/abevol/hostmcp/releases/download/v0.1.0/hostmcp-v0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "c0db2f930c12169ab8fe9089827f1601f18eea25cb89b6b67a4ecf607d710a57"
    end
    on_intel do
      url "https://github.com/abevol/hostmcp/releases/download/v0.1.0/hostmcp-v0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "8f01c5f7a9f24f08536e15cfb3d18cca83aa59f6ad54dcfec1fcb64e02df4f11"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/abevol/hostmcp/releases/download/v0.1.0/hostmcp-v0.1.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "00f6cbe42bc99e3850b8d1d3730745d2de7ca27b97fd03934f70fdf4db6c4c16"
    end
    on_intel do
      url "https://github.com/abevol/hostmcp/releases/download/v0.1.0/hostmcp-v0.1.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f18b55531c11fd4fd298fb5e47ad1c0c52da741ebb895e1c587577efd1c5c291"
    end
  end

  def install
    bin.install "hostmcp"
    bin.install "hostmcp-tsfunnel"
    bash_completion.install "completions/hostmcp.bash" => "hostmcp"
    zsh_completion.install "completions/_hostmcp"
    fish_completion.install "completions/hostmcp.fish"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/hostmcp --version")
  end
end
