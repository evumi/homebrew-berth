# Generated from a minisign-verified Berth release; do not edit.
class Cli < Formula
  desc "Command-line client for the Berth self-hosted PaaS"
  homepage "https://github.com/evumi/homebrew-berth"
  version "0.5.21"

  on_macos do
    on_arm do
      url "https://releases.bunship.site/berth/v0.5.21/berth-darwin-arm64", using: :nounzip
      sha256 "d8b0c5a4acd44211895aad90ab5dbedb2e2c0f929a3b4970fef0474b3e40188c"
    end
    on_intel do
      url "https://releases.bunship.site/berth/v0.5.21/berth-darwin-amd64", using: :nounzip
      sha256 "cdba7df908775db5bf627d213ed84c8abf532decb82e75d5426fd80a10524ee2"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.bunship.site/berth/v0.5.21/berth-linux-arm64", using: :nounzip
      sha256 "4ef10eb4e54ca8ac80831ad454ce458b636f72bb359e4995dfd0d4241d830143"
    end
    on_intel do
      url "https://releases.bunship.site/berth/v0.5.21/berth-linux-amd64", using: :nounzip
      sha256 "514f3249f4a93d143766c1814cf2391da23bf664c7d10cb2c7658c7283d8527f"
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
