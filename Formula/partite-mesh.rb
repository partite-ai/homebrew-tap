class PartiteMesh < Formula
  desc "Partite Mesh server"
  homepage "https://partite.ai"
  version "1.0.0-beta9"

  on_macos do
    on_arm do
      url "https://github.com/partite-ai/mesh/releases/download/v1.0.0-beta9/partite-mesh-darwin-arm64.tar.gz"
      sha256 "5cb216b670c78a0ea4dfd8b71a12df273989c79e654c2e2543bcd0f501b78b50"
    end
    on_intel do
      url "https://github.com/partite-ai/mesh/releases/download/v1.0.0-beta9/partite-mesh-darwin-amd64.tar.gz"
      sha256 "06f5bf7ce99ae65c60bbebaf268fad6a3f05ba1aa185fff3d23de7a503ab5206"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/partite-ai/mesh/releases/download/v1.0.0-beta9/partite-mesh-linux-arm64.tar.gz"
      sha256 "b990f92d18aeda62e509b7698076ce99528108a38aca1b67578508fb65fde88b"
    end
    on_intel do
      url "https://github.com/partite-ai/mesh/releases/download/v1.0.0-beta9/partite-mesh-linux-amd64.tar.gz"
      sha256 "372351ad888d53947b93f355e0bfecb7fba125f70b23ca0bcea99367feca2444"
    end
  end

  def install
    bin.install "partite-mesh"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/partite-mesh --version")
  end
end
