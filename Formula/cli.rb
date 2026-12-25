# Generated from a minisign-verified Berth release; do not edit.
class Cli < Formula
  desc "Command-line client for the Berth self-hosted PaaS"
  homepage "https://github.com/evumi/homebrew-berth"
  version "0.5.20"

  on_macos do
    on_arm do
      url "https://releases.bunship.site/berth/v0.5.20/berth-darwin-arm64", using: :nounzip
      sha256 "c47cbc6ae382e379d6bb7c46fc9a1612599c4c4990973ac4df9ad22ebadd1b6f"
    end
    on_intel do
      url "https://releases.bunship.site/berth/v0.5.20/berth-darwin-amd64", using: :nounzip
      sha256 "2fd22ddd575f4bdc9901f228050adf9ba04ca9eb1dbf24309e17d3c7855191c0"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.bunship.site/berth/v0.5.20/berth-linux-arm64", using: :nounzip
      sha256 "d2097fc96db3ed318d3e58afa9bf9811c1105d8200dd1d3b3f560e147883e944"
    end
    on_intel do
      url "https://releases.bunship.site/berth/v0.5.20/berth-linux-amd64", using: :nounzip
      sha256 "31500e73650e168664fdcd29d68a8b11a426a76c836809ba308bc026a8c6b36e"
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
