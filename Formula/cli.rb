# Generated from a minisign-verified Berth release; do not edit.
class Cli < Formula
  desc "Command-line client for the Berth self-hosted PaaS"
  homepage "https://github.com/evumi/homebrew-berth"
  version "0.5.1"

  on_macos do
    on_arm do
      url "https://releases.bunship.site/berth/v0.5.1/berth-darwin-arm64", using: :nounzip
      sha256 "9d6cb3b094d88914c16a2f16f73f099356bf1a9a51709716143887c4c1773cf2"
    end
    on_intel do
      url "https://releases.bunship.site/berth/v0.5.1/berth-darwin-amd64", using: :nounzip
      sha256 "c3f1048131543cf49ff4c542afbebc512385a5559a7b3de0f8c24abe5b0d8657"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.bunship.site/berth/v0.5.1/berth-linux-arm64", using: :nounzip
      sha256 "7869f4ca3ee732eda397c25065d88266b512e17ca2fb33f6fa568d62f0858252"
    end
    on_intel do
      url "https://releases.bunship.site/berth/v0.5.1/berth-linux-amd64", using: :nounzip
      sha256 "af3c7c88ea1d4b989c123ff5883b3e6ff46ceccb2b7599fdf16689fd42dfd934"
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
