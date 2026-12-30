# Generated from a minisign-verified Berth release; do not edit.
class Cli < Formula
  desc "Command-line client for the Berth self-hosted PaaS"
  homepage "https://github.com/evumi/homebrew-berth"
  version "0.5.23"

  on_macos do
    on_arm do
      url "https://releases.bunship.site/berth/v0.5.23/berth-darwin-arm64", using: :nounzip
      sha256 "79f77bad99debf5bfdb96f0abe6e26bb183167ffaaac2ddfdcfbe00374f37ecf"
    end
    on_intel do
      url "https://releases.bunship.site/berth/v0.5.23/berth-darwin-amd64", using: :nounzip
      sha256 "acdb9b6dcb3342e8cd64c94bcfa3fb57cd10b9a5f688c1f3f3f60ba30497c22e"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.bunship.site/berth/v0.5.23/berth-linux-arm64", using: :nounzip
      sha256 "af440d290d412067f67da28894cc2642781eeda91386d8b48da90035f52a8f3b"
    end
    on_intel do
      url "https://releases.bunship.site/berth/v0.5.23/berth-linux-amd64", using: :nounzip
      sha256 "c6d555aa2b2c51fad850633cf671c8d2d8a664dc7f35e7f05b3c6710c2e0a3f0"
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
