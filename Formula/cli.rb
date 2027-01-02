# Generated from a minisign-verified Berth release; do not edit.
class Cli < Formula
  desc "Command-line client for the Berth self-hosted PaaS"
  homepage "https://github.com/evumi/homebrew-berth"
  version "0.5.27"

  on_macos do
    on_arm do
      url "https://releases.bunship.site/berth/v0.5.27/berth-darwin-arm64", using: :nounzip
      sha256 "7758099340017a7494c263148a0c30ec0bb5e2db9743fa7c43c72dbcc1dd3459"
    end
    on_intel do
      url "https://releases.bunship.site/berth/v0.5.27/berth-darwin-amd64", using: :nounzip
      sha256 "ab0c053c855797af9798e5a68b0861112537bf3c0de857ae2ec04bb5c2c8b6b6"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.bunship.site/berth/v0.5.27/berth-linux-arm64", using: :nounzip
      sha256 "0c5035bc868a2c01309322a0171d5e896ee89dc8a9694fab8bc4bdaa5676a442"
    end
    on_intel do
      url "https://releases.bunship.site/berth/v0.5.27/berth-linux-amd64", using: :nounzip
      sha256 "87ac7dd3709cf7718330194a1cd48c299f24d9fdb47cef8285fe30b6ed343fdf"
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
