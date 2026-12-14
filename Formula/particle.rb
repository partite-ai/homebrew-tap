class Particle < Formula
  desc "Build and run sandboxed tools for LLMs, from the shell or over MCP"
  homepage "https://github.com/partite-ai/particles"
  version "1.2.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/partite-ai/particles/releases/download/v1.2.0/particle-v1.2.0-darwin-arm64.tar.gz"
      sha256 "80202d92932c25c8d68a3ad351172180461194aa97c9191bc7b10f07e0e3f1d2"
    end
    on_intel do
      url "https://github.com/partite-ai/particles/releases/download/v1.2.0/particle-v1.2.0-darwin-amd64.tar.gz"
      sha256 "7e7db496f603dedaf8100fcaacbe046b779924ad783a7d88cdd4193ee9a97b1c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/partite-ai/particles/releases/download/v1.2.0/particle-v1.2.0-linux-arm64.tar.gz"
      sha256 "6856a819fd26465dda7b4866c29cad188e48cffafcd2ebb158d572529c08fd4b"
    end
    on_intel do
      url "https://github.com/partite-ai/particles/releases/download/v1.2.0/particle-v1.2.0-linux-amd64.tar.gz"
      sha256 "0acf876c121903aebb451bf984f2866d58216409b5e0b5e48b01e716def01908"
    end
  end

  def install
    bin.install "particle"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/particle --version")
  end
end
