# Generated from a minisign-verified Berth release; do not edit.
class Cli < Formula
  desc "Command-line client for the Berth self-hosted PaaS"
  homepage "https://github.com/evumi/homebrew-berth"
  version "0.5.11"

  on_macos do
    on_arm do
      url "https://releases.bunship.site/berth/v0.5.11/berth-darwin-arm64", using: :nounzip
      sha256 "e080d9b7c5e9d35f510a3c9f0e98a013cf32044f6ff3a80553ae15e989edd4f2"
    end
    on_intel do
      url "https://releases.bunship.site/berth/v0.5.11/berth-darwin-amd64", using: :nounzip
      sha256 "5b1cd79b5035e1b5c63f7eb03ec6c1327db26c88ed6694cc2234c031eaed64a7"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.bunship.site/berth/v0.5.11/berth-linux-arm64", using: :nounzip
      sha256 "33778b2d5ca4361cf844a26d3ac3cbc51594bda8346b128614fd5c3efae4e5e7"
    end
    on_intel do
      url "https://releases.bunship.site/berth/v0.5.11/berth-linux-amd64", using: :nounzip
      sha256 "7cf88a28a21001aa6f084a4d0c7ad787c764b972cf09d12fa08c7250499510e0"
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
