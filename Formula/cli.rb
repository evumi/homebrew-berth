# Generated from a minisign-verified Berth release; do not edit.
class Cli < Formula
  desc "Command-line client for the Berth self-hosted PaaS"
  homepage "https://github.com/evumi/homebrew-berth"
  version "0.5.15"

  on_macos do
    on_arm do
      url "https://releases.bunship.site/berth/v0.5.15/berth-darwin-arm64", using: :nounzip
      sha256 "ed410156918334a1f4c7260d4c1acc29755d54e8687891a90c967a9d6e9a45cd"
    end
    on_intel do
      url "https://releases.bunship.site/berth/v0.5.15/berth-darwin-amd64", using: :nounzip
      sha256 "2df559cb1d22563083e949a0b5382182caeed87a0df005bc335ef3e350a5eb85"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.bunship.site/berth/v0.5.15/berth-linux-arm64", using: :nounzip
      sha256 "cdeec4f86f04f0d7f59554f9c029929384e73a421dcc5eb644184d743262bd31"
    end
    on_intel do
      url "https://releases.bunship.site/berth/v0.5.15/berth-linux-amd64", using: :nounzip
      sha256 "8231282c1feb5628bb9fb338b7bce6197327347947ebb3f89f67c34446d052d4"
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
