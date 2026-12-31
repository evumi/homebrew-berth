# Generated from a minisign-verified Berth release; do not edit.
class Cli < Formula
  desc "Command-line client for the Berth self-hosted PaaS"
  homepage "https://github.com/evumi/homebrew-berth"
  version "0.5.25"

  on_macos do
    on_arm do
      url "https://releases.bunship.site/berth/v0.5.25/berth-darwin-arm64", using: :nounzip
      sha256 "cd2f87fc900a6d777df69c9544438aaeb22789592bc4387febe9ecdcf16c1301"
    end
    on_intel do
      url "https://releases.bunship.site/berth/v0.5.25/berth-darwin-amd64", using: :nounzip
      sha256 "92df7b76bd9bd77059ad4e8d56604efb19a4f23917e97757cc41a5342df878ce"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.bunship.site/berth/v0.5.25/berth-linux-arm64", using: :nounzip
      sha256 "01a7a19dab9aa1bb194c013a3980149125b11b8a63815c4e0a298ff6a72b8d3d"
    end
    on_intel do
      url "https://releases.bunship.site/berth/v0.5.25/berth-linux-amd64", using: :nounzip
      sha256 "6a82e160fd01c32c673aa9903198c42ba788eacd49640a827dfb8bf3297ab7db"
    end
  end

  def install
    platform = OS.mac? ? "darwin" : "linux"
    arch = Hardware::CPU.arm? ? "arm64" : "amd64"
    bin.install "berth-#{platform}-#{arch}" => "berth"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/berth version")
  end
end
