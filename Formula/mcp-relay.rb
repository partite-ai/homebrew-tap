class McpRelay < Formula
  desc "Serve an MCP server to a Partite mesh without opening a port"
  homepage "https://github.com/partite-ai/mcptunnel"
  version "0.1.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/partite-ai/mcptunnel/releases/download/v0.1.0/partite-mcp-relay-darwin-arm64.tar.gz"
      sha256 "b892b01c028d42bac70158a555c2d3e55695199fc6f90f83b951d84193611c4d"
    end
    on_intel do
      url "https://github.com/partite-ai/mcptunnel/releases/download/v0.1.0/partite-mcp-relay-darwin-amd64.tar.gz"
      sha256 "09d824c9d7658928201156c4f2b4207c1fbbf4afc8fb7e76f066c58d3755017e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/partite-ai/mcptunnel/releases/download/v0.1.0/partite-mcp-relay-linux-arm64.tar.gz"
      sha256 "6860620dc8dfa69178cd446f1e2cd88db171c887d646233b81f55a04423cfbb7"
    end
    on_intel do
      url "https://github.com/partite-ai/mcptunnel/releases/download/v0.1.0/partite-mcp-relay-linux-amd64.tar.gz"
      sha256 "dd8464c57b11c0b632692bf60db50fafd5887f91b3afb758a829ca7843eb567b"
    end
  end

  def install
    bin.install "partite-mcp-relay"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/partite-mcp-relay version")
  end
end
