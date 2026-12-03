class Cli < Formula
  desc "Command-line interface for Partite"
  homepage "https://partite.ai"
  version "1.0.1"

  on_macos do
    on_arm do
      url "https://github.com/partite-ai/cli/releases/download/v1.0.1/partite-darwin-arm64.tar.gz"
      sha256 "8a49f90ebcac4c122b8798ba102cd7442178cdb68d2b0e7c382054bdc902cdf7"
    end
    on_intel do
      url "https://github.com/partite-ai/cli/releases/download/v1.0.1/partite-darwin-amd64.tar.gz"
      sha256 "ce4beae6d9bdacbd17521956395c34207df07a7e07de13a3008f45d5cf709b31"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/partite-ai/cli/releases/download/v1.0.1/partite-linux-arm64.tar.gz"
      sha256 "9d344f84b5f9b0178ddc0a97b709f9b23f6ce702203c0cb3bf9a249a6cd488b8"
    end
    on_intel do
      url "https://github.com/partite-ai/cli/releases/download/v1.0.1/partite-linux-amd64.tar.gz"
      sha256 "689e1ce2f4337d06891da9c7153f4bd2f4a022848719ea550eb0c6483ca143d0"
    end
  end

  def install
    bin.install "partite"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/partite --version")
  end
end
