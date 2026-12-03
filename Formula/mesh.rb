class Mesh < Formula
  desc "Partite Mesh server"
  homepage "https://partite.ai"
  version "1.0.0-beta10"

  on_macos do
    on_arm do
      url "https://github.com/partite-ai/mesh/releases/download/v1.0.0-beta10/partite-mesh-darwin-arm64.tar.gz"
      sha256 "ce203ef69498a15438214836b323014fa63e3fecde0ec75d7b739ea677f2a91a"
    end
    on_intel do
      url "https://github.com/partite-ai/mesh/releases/download/v1.0.0-beta10/partite-mesh-darwin-amd64.tar.gz"
      sha256 "cd56ae256754c8f2d73e0632bdc21d42c1cdd76237799d6fc16322a31eb3a9b5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/partite-ai/mesh/releases/download/v1.0.0-beta10/partite-mesh-linux-arm64.tar.gz"
      sha256 "46b20f1f987cc9bd810b09cc8f4c5452ced3eb6c69016dcd4f4dd34e2df0c6e2"
    end
    on_intel do
      url "https://github.com/partite-ai/mesh/releases/download/v1.0.0-beta10/partite-mesh-linux-amd64.tar.gz"
      sha256 "01fc727b88eb9a358f0bb941d931cc5b98bddbd7af10aac5259ff897d94cc114"
    end
  end

  def install
    bin.install "partite-mesh"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/partite-mesh --version")
  end
end
