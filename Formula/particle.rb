class Particle < Formula
  desc "Build and run sandboxed tools for LLMs, from the shell or over MCP"
  homepage "https://github.com/partite-ai/particles"
  version "1.1.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/partite-ai/particles/releases/download/v1.1.0/particle-v1.1.0-darwin-arm64.tar.gz"
      sha256 "5c33a70d52161f450900bcf4c1d1d11b82ffdd3eaa42f3f60b419fdb73ff31fd"
    end
    on_intel do
      url "https://github.com/partite-ai/particles/releases/download/v1.1.0/particle-v1.1.0-darwin-amd64.tar.gz"
      sha256 "9fe9c5caa5cbf9d696b1599d232fb577d5e4e1996c40cab0188f124318cac592"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/partite-ai/particles/releases/download/v1.1.0/particle-v1.1.0-linux-arm64.tar.gz"
      sha256 "f9e3fc91f645c462738457533e05827ecbaa4b9520ebe7a17e88260e8157fd46"
    end
    on_intel do
      url "https://github.com/partite-ai/particles/releases/download/v1.1.0/particle-v1.1.0-linux-amd64.tar.gz"
      sha256 "f36bd102925d94a4da6f6b4e58d0894412c2b1e018c562b2eded0dd3441f7230"
    end
  end

  def install
    bin.install "particle"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/particle --version")
  end
end
