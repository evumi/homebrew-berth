# Generated from a minisign-verified Berth release; do not edit.
class Cli < Formula
  desc "Command-line client for the Berth self-hosted PaaS"
  homepage "https://github.com/evumi/homebrew-berth"
  version "0.5.8"

  on_macos do
    on_arm do
      url "https://releases.bunship.site/berth/v0.5.8/berth-darwin-arm64", using: :nounzip
      sha256 "65e3022d9e57f1ef1685c60447db5300b89635ff3a3065498194b53ffdb9a5a9"
    end
    on_intel do
      url "https://releases.bunship.site/berth/v0.5.8/berth-darwin-amd64", using: :nounzip
      sha256 "fff1e8ac8d7b27b9920cf8440520c99c441429e0dbb1c3cd8436462b394fee29"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.bunship.site/berth/v0.5.8/berth-linux-arm64", using: :nounzip
      sha256 "5eda6c51d5c4e84285a3e76870c39d04b5cebc333735307d0deaa0199bf02a8e"
    end
    on_intel do
      url "https://releases.bunship.site/berth/v0.5.8/berth-linux-amd64", using: :nounzip
      sha256 "cb6e95200e198faa22d9d2a32029e8b72daaf1b77ff0cbcedf62f5ab5c22f809"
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
