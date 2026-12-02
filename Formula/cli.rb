# Generated from a minisign-verified Berth release; do not edit.
class Cli < Formula
  desc "Command-line client for the Berth self-hosted PaaS"
  homepage "https://github.com/evumi/homebrew-berth"
  version "0.3.1"

  on_macos do
    on_arm do
      url "https://releases.bunship.site/berth/v0.3.1/berth-darwin-arm64", using: :nounzip
      sha256 "882c5a640d4c14a8ce385139748b22f3cf4ec94aac203998e43b22a3fa1c894f"
    end
    on_intel do
      url "https://releases.bunship.site/berth/v0.3.1/berth-darwin-amd64", using: :nounzip
      sha256 "fc69be2518290616d47d9f44b5188b5db9288f94b6c757eaa7ca99933f427a2f"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.bunship.site/berth/v0.3.1/berth-linux-arm64", using: :nounzip
      sha256 "2913611a840ca4bc0e0af8f7238e79a87769d61deaa1c6ce0233a39bfc9668fb"
    end
    on_intel do
      url "https://releases.bunship.site/berth/v0.3.1/berth-linux-amd64", using: :nounzip
      sha256 "a7b686cc903f2af87cdb0257050456b441af09de39e7c8e89588ac4e5acab85d"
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
