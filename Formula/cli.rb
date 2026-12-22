# Generated from a minisign-verified Berth release; do not edit.
class Cli < Formula
  desc "Command-line client for the Berth self-hosted PaaS"
  homepage "https://github.com/evumi/homebrew-berth"
  version "0.5.16"

  on_macos do
    on_arm do
      url "https://releases.bunship.site/berth/v0.5.16/berth-darwin-arm64", using: :nounzip
      sha256 "5832020a22e44540f2beb84f984653dfc85c9a30a978a8d00651118f8b926480"
    end
    on_intel do
      url "https://releases.bunship.site/berth/v0.5.16/berth-darwin-amd64", using: :nounzip
      sha256 "c00f683065302737c57be18c5351e044cf29ea726347221ba2e5655d949e5f03"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.bunship.site/berth/v0.5.16/berth-linux-arm64", using: :nounzip
      sha256 "39f7dcf6880e6d072925bfca27a6ac16fcce5b894554476742b78ba9467b4e6c"
    end
    on_intel do
      url "https://releases.bunship.site/berth/v0.5.16/berth-linux-amd64", using: :nounzip
      sha256 "883d2faa03498709fdb0f696adb3e7fd7682d5ab06a6f8485f691814d490c30c"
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
