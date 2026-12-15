# Generated from a minisign-verified Berth release; do not edit.
class Cli < Formula
  desc "Command-line client for the Berth self-hosted PaaS"
  homepage "https://github.com/evumi/homebrew-berth"
  version "0.5.9"

  on_macos do
    on_arm do
      url "https://releases.bunship.site/berth/v0.5.9/berth-darwin-arm64", using: :nounzip
      sha256 "1df667faa4fb8d70143bea8d7410d7896bd4b578c09b8bf593cee32a2ef0a2e1"
    end
    on_intel do
      url "https://releases.bunship.site/berth/v0.5.9/berth-darwin-amd64", using: :nounzip
      sha256 "7e2d43e7d2f9878f5b2e8682ccb604c8b8fc4c2d1b072a22f4516ca69602d851"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.bunship.site/berth/v0.5.9/berth-linux-arm64", using: :nounzip
      sha256 "2626c8efecd3852c86d2cfc30af27cd7c9fd2f52de2dc1b4d322c7f5c1bfff06"
    end
    on_intel do
      url "https://releases.bunship.site/berth/v0.5.9/berth-linux-amd64", using: :nounzip
      sha256 "4a6e6786feff247c5ca3e824ce802b9d07d1d27c163c930a097cd902833c288d"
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
