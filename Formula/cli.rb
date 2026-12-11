# Generated from a minisign-verified Berth release; do not edit.
class Cli < Formula
  desc "Command-line client for the Berth self-hosted PaaS"
  homepage "https://github.com/evumi/homebrew-berth"
  version "0.5.4"

  on_macos do
    on_arm do
      url "https://releases.bunship.site/berth/v0.5.4/berth-darwin-arm64", using: :nounzip
      sha256 "6923aff2b72814e33758449242bebee96f5ef7d79f9ce76bff3b7375b514acbe"
    end
    on_intel do
      url "https://releases.bunship.site/berth/v0.5.4/berth-darwin-amd64", using: :nounzip
      sha256 "0f18ee9205cdd59b3fedfe2fdd19a8ea91c1f0e0b4ddaef8126b55775dc4d76a"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.bunship.site/berth/v0.5.4/berth-linux-arm64", using: :nounzip
      sha256 "8a0a2d9069cdbc573ba7347fb55e418159ce202aea10c27a28de8552d288f602"
    end
    on_intel do
      url "https://releases.bunship.site/berth/v0.5.4/berth-linux-amd64", using: :nounzip
      sha256 "e9f019a2cb492a44df15a8230100b5240751ea2f306491761c9dac1677f318ca"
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
