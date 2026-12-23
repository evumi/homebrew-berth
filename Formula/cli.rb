# Generated from a minisign-verified Berth release; do not edit.
class Cli < Formula
  desc "Command-line client for the Berth self-hosted PaaS"
  homepage "https://github.com/evumi/homebrew-berth"
  version "0.5.17"

  on_macos do
    on_arm do
      url "https://releases.bunship.site/berth/v0.5.17/berth-darwin-arm64", using: :nounzip
      sha256 "b89fcf917f572964a426ad71dd3a3d7bec6ad63578ba1cf00dd992e286d6bef0"
    end
    on_intel do
      url "https://releases.bunship.site/berth/v0.5.17/berth-darwin-amd64", using: :nounzip
      sha256 "a7d8b4188c99267338bc202c5da4756670f69d127c0a02cceb0ce6148f36eeec"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.bunship.site/berth/v0.5.17/berth-linux-arm64", using: :nounzip
      sha256 "fe1f84b971817fcc98208b82070c6b90f82f6e7c8280601f25d874eef5197dc3"
    end
    on_intel do
      url "https://releases.bunship.site/berth/v0.5.17/berth-linux-amd64", using: :nounzip
      sha256 "6559a58d7abee09508e50db150f39d595621d60b48f46a80a2847805125e317b"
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
