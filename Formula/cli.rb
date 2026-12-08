# Generated from a minisign-verified Berth release; do not edit.
class Cli < Formula
  desc "Command-line client for the Berth self-hosted PaaS"
  homepage "https://github.com/evumi/homebrew-berth"
  version "0.4.1"

  on_macos do
    on_arm do
      url "https://releases.bunship.site/berth/v0.4.1/berth-darwin-arm64", using: :nounzip
      sha256 "1a06a01422058b59a4a339263cdaa67498c87e945b1d626cc338acea395260d6"
    end
    on_intel do
      url "https://releases.bunship.site/berth/v0.4.1/berth-darwin-amd64", using: :nounzip
      sha256 "78882aa313a40d496fc492221cd993be96295c929558e8dba637ccf03bfc9158"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.bunship.site/berth/v0.4.1/berth-linux-arm64", using: :nounzip
      sha256 "176b70053dd312fbf388e9376d16983fe451c393fafd9020e5b4f7456630f4c0"
    end
    on_intel do
      url "https://releases.bunship.site/berth/v0.4.1/berth-linux-amd64", using: :nounzip
      sha256 "871b85ff0014124059292f3fa8d8f4f5e3bfdea295336d3ea38f3b98b379910d"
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
