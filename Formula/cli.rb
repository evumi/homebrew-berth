# Generated from a minisign-verified Berth release; do not edit.
class Cli < Formula
  desc "Command-line client for the Berth self-hosted PaaS"
  homepage "https://github.com/evumi/homebrew-berth"
  version "0.5.26"

  on_macos do
    on_arm do
      url "https://releases.bunship.site/berth/v0.5.26/berth-darwin-arm64", using: :nounzip
      sha256 "a65eb85f13357095eb6810c65a0f1996f9f8ac1b6c2415a5eb7f921366e4ba47"
    end
    on_intel do
      url "https://releases.bunship.site/berth/v0.5.26/berth-darwin-amd64", using: :nounzip
      sha256 "af4c03272fb17a1e22b53f8f3133e15d4cb8d68df3acc592026fe4d1d49ea766"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.bunship.site/berth/v0.5.26/berth-linux-arm64", using: :nounzip
      sha256 "bceac58efbf26f272a89ab1545607313dc09c93095c042e904a3482c35b30334"
    end
    on_intel do
      url "https://releases.bunship.site/berth/v0.5.26/berth-linux-amd64", using: :nounzip
      sha256 "144e6bf4823b6f52628c5848ee77cc3590870ccb17e604adce0eec5046162ec1"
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
