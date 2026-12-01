class Partite < Formula
  desc "Command-line interface for Partite"
  homepage "https://partite.ai"
  version "1.0.0"

  on_macos do
    on_arm do
      url "https://github.com/partite-ai/cli/releases/download/v1.0.0/partite-darwin-arm64.tar.gz"
      sha256 "654892a511ceb576c2fcdf06d7abc4b4769a5cfe6a0e647ecbe00cde5faf3b52"
    end
    on_intel do
      url "https://github.com/partite-ai/cli/releases/download/v1.0.0/partite-darwin-amd64.tar.gz"
      sha256 "6d16ac36aab87b5fefb97d3e130d89c5af460158e757f32c7ed644697e4e2b7c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/partite-ai/cli/releases/download/v1.0.0/partite-linux-arm64.tar.gz"
      sha256 "76b0948ce14e7a65e06d405171accfb35831a85523b9e67ee1fbf6869d0d157c"
    end
    on_intel do
      url "https://github.com/partite-ai/cli/releases/download/v1.0.0/partite-linux-amd64.tar.gz"
      sha256 "62583d5261691fb6b2c57892cdbc12138c55166599082ba84e74b59fc415e0be"
    end
  end

  def install
    bin.install "partite"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/partite --version")
  end
end
