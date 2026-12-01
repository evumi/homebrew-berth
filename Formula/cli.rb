# Generated from a minisign-verified Berth release; do not edit.
class Cli < Formula
  desc "Command-line client for the Berth self-hosted PaaS"
  homepage "https://github.com/evumi/homebrew-berth"
  version "0.3.0"

  on_macos do
    on_arm do
      url "https://releases.bunship.site/berth/v0.3.0/berth-darwin-arm64", using: :nounzip
      sha256 "ff22a09f6de094829fde9336e3735c4ce0ee118c165726d3a3271bf0b760d142"
    end
    on_intel do
      url "https://releases.bunship.site/berth/v0.3.0/berth-darwin-amd64", using: :nounzip
      sha256 "7aae41688702c154ebb16d33de5014b7aec6d17bf5d7dd245265533a5893c4cf"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.bunship.site/berth/v0.3.0/berth-linux-arm64", using: :nounzip
      sha256 "8de3491cba6dc79b26cae03d73f88aca2d627aea0d1dde134aa0e42cf17b66ee"
    end
    on_intel do
      url "https://releases.bunship.site/berth/v0.3.0/berth-linux-amd64", using: :nounzip
      sha256 "c45d93935c3051051a34291b4dba48bf1d034d14586454f889f50be4c05f32ee"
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
