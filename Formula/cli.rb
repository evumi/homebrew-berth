# Generated from a minisign-verified Berth release; do not edit.
class Cli < Formula
  desc "Command-line client for the Berth self-hosted PaaS"
  homepage "https://github.com/evumi/homebrew-berth"
  version "0.3.2"

  on_macos do
    on_arm do
      url "https://releases.bunship.site/berth/v0.3.2/berth-darwin-arm64", using: :nounzip
      sha256 "d041246cacfbadaa084b0f370fdc7f457b3e60f71ec0c8319b482afc7a7de3a9"
    end
    on_intel do
      url "https://releases.bunship.site/berth/v0.3.2/berth-darwin-amd64", using: :nounzip
      sha256 "522f56a7935ca4a9ba16ca7baa4c308fc4c8446963144c207b85a3a30521ebb8"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.bunship.site/berth/v0.3.2/berth-linux-arm64", using: :nounzip
      sha256 "4da8c7388106db82ab40556953a80633cc8792446045a4c2dc64a5843d6b4a32"
    end
    on_intel do
      url "https://releases.bunship.site/berth/v0.3.2/berth-linux-amd64", using: :nounzip
      sha256 "029f30636207adc1fc397051c18b5173647d10e89a59edcc0a851cf1d30c6f21"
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
