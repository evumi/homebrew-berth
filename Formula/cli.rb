# Generated from a minisign-verified Berth release; do not edit.
class Cli < Formula
  desc "Command-line client for the Berth self-hosted PaaS"
  homepage "https://github.com/evumi/homebrew-berth"
  version "0.5.3"

  on_macos do
    on_arm do
      url "https://releases.bunship.site/berth/v0.5.3/berth-darwin-arm64", using: :nounzip
      sha256 "405bb044e81ac45feb77ea9b7f39ae4c7c16f79eb3724a80b30f26b308bf3fd8"
    end
    on_intel do
      url "https://releases.bunship.site/berth/v0.5.3/berth-darwin-amd64", using: :nounzip
      sha256 "fa3fbd7f20d706b16cafe161535e84d9e7d0c83be92c7bc79c3d15c66bfbf745"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.bunship.site/berth/v0.5.3/berth-linux-arm64", using: :nounzip
      sha256 "3121243f0910bc8ceb2f297583d47ef777318606694249358b9169cc38581b79"
    end
    on_intel do
      url "https://releases.bunship.site/berth/v0.5.3/berth-linux-amd64", using: :nounzip
      sha256 "e7f071b3a36689eb7c76dbd940308f157b75ab8006af322da64434cf55bf0b95"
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
