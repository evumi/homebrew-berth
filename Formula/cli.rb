# Generated from a minisign-verified Berth release; do not edit.
class Cli < Formula
  desc "Command-line client for the Berth self-hosted PaaS"
  homepage "https://github.com/evumi/homebrew-berth"
  version "0.3.4"

  on_macos do
    on_arm do
      url "https://releases.bunship.site/berth/v0.3.4/berth-darwin-arm64", using: :nounzip
      sha256 "d5442d6de634393f0eaa85c0dd5c52b93f439b7e854c8cbaff21783d4415f1b2"
    end
    on_intel do
      url "https://releases.bunship.site/berth/v0.3.4/berth-darwin-amd64", using: :nounzip
      sha256 "4a8000c69b17cd2534de44f111d81ee64376c385bdaefff3e34cf238e7af0a82"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.bunship.site/berth/v0.3.4/berth-linux-arm64", using: :nounzip
      sha256 "8f35e5628ac096894218246881703f923b27c0794f8e4a942c23cfc94b796da8"
    end
    on_intel do
      url "https://releases.bunship.site/berth/v0.3.4/berth-linux-amd64", using: :nounzip
      sha256 "ac301a252ad124d15d26d8acb8d94787909c37a85138b5280e8ce6ea428cd8bc"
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
