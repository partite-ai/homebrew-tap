class Particle < Formula
  desc "Build and run sandboxed tools for LLMs, from the shell or over MCP"
  homepage "https://github.com/partite-ai/particles"
  version "1.2.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/partite-ai/particles/releases/download/v1.2.1/particle-v1.2.1-darwin-arm64.tar.gz"
      sha256 "c0d4bec6b01f2d95719ff9625782c1035a79e95c616292033277669cd4b3b103"
    end
    on_intel do
      url "https://github.com/partite-ai/particles/releases/download/v1.2.1/particle-v1.2.1-darwin-amd64.tar.gz"
      sha256 "df29570d44247f7106748244b3abac73d81ebd1d930e46caaffc84ab07483bc2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/partite-ai/particles/releases/download/v1.2.1/particle-v1.2.1-linux-arm64.tar.gz"
      sha256 "5882eb89ceacf122e5ad9854b66aa4afce8bd1667eeb2e5f87e3e875ae7f0100"
    end
    on_intel do
      url "https://github.com/partite-ai/particles/releases/download/v1.2.1/particle-v1.2.1-linux-amd64.tar.gz"
      sha256 "524d4fa2b0038b5cf8d76291a656d500f2d36750c9e66b1b350eac621ec1ec7a"
    end
  end

  def install
    bin.install "particle"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/particle --version")
  end
end
