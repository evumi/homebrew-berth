# Generated from a minisign-verified Berth release; do not edit.
class Cli < Formula
  desc "Command-line client for the Berth self-hosted PaaS"
  homepage "https://github.com/evumi/homebrew-berth"
  version "0.5.12"

  on_macos do
    on_arm do
      url "https://releases.bunship.site/berth/v0.5.12/berth-darwin-arm64", using: :nounzip
      sha256 "c617394d49680d248984d1ab135fbf83ebf3e898f76d8b3e9839d522404a656a"
    end
    on_intel do
      url "https://releases.bunship.site/berth/v0.5.12/berth-darwin-amd64", using: :nounzip
      sha256 "967c2ed5c3deec2a8959edab58272e2f3d12ffce1eace3fc1cc519619a090eab"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.bunship.site/berth/v0.5.12/berth-linux-arm64", using: :nounzip
      sha256 "90c9f1199b3bb610757fa18d56b6892fbb6848259a5f16f1655d2ac7ab575aea"
    end
    on_intel do
      url "https://releases.bunship.site/berth/v0.5.12/berth-linux-amd64", using: :nounzip
      sha256 "456339b1398eb04f58776a830aa7bee5bd51b47635a10cf94f8658dbe4ed5e5f"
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
