# Generated from a minisign-verified Berth release; do not edit.
class Cli < Formula
  desc "Command-line client for the Berth self-hosted PaaS"
  homepage "https://github.com/evumi/homebrew-berth"
  version "0.5.10"

  on_macos do
    on_arm do
      url "https://releases.bunship.site/berth/v0.5.10/berth-darwin-arm64", using: :nounzip
      sha256 "9dade6f0729b336d00235dfb617ed3fa80211dfdbd9470766319bb35d983c5dd"
    end
    on_intel do
      url "https://releases.bunship.site/berth/v0.5.10/berth-darwin-amd64", using: :nounzip
      sha256 "20e1a4f9797203a46602987048dde9fa80ec9e3ec2ab74c48fc7523cfb82e66f"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.bunship.site/berth/v0.5.10/berth-linux-arm64", using: :nounzip
      sha256 "2d063a6f9a49d590caa7f9ed5fe3c4eedb612999bde0e860cecc6b084040bf3e"
    end
    on_intel do
      url "https://releases.bunship.site/berth/v0.5.10/berth-linux-amd64", using: :nounzip
      sha256 "d2273b001efbdddf5025647afa107075ce444db95fa133184ed04864d6cfba4c"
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
