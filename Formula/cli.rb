# Generated from a minisign-verified Berth release; do not edit.
class Cli < Formula
  desc "Command-line client for the Berth self-hosted PaaS"
  homepage "https://github.com/evumi/homebrew-berth"
  version "0.3.5"

  on_macos do
    on_arm do
      url "https://releases.bunship.site/berth/v0.3.5/berth-darwin-arm64", using: :nounzip
      sha256 "79232d0dffe03183543d6242cf3762001afe8eba1d7c4ece7fac8ade693a74d8"
    end
    on_intel do
      url "https://releases.bunship.site/berth/v0.3.5/berth-darwin-amd64", using: :nounzip
      sha256 "3093751d36ad4a1d619cc92fbb5767741acfb2143b5505050c8bc104131f31c1"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.bunship.site/berth/v0.3.5/berth-linux-arm64", using: :nounzip
      sha256 "939b3cdabf2e8f77607f3c6366ccde96462f994d5175ce50af72d6fdb046eb48"
    end
    on_intel do
      url "https://releases.bunship.site/berth/v0.3.5/berth-linux-amd64", using: :nounzip
      sha256 "070ea6106088404d43a5e721fd81a92a984a4d25991d71f7168d8721e1b90a47"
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
