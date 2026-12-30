# Generated from a minisign-verified Berth release; do not edit.
class Cli < Formula
  desc "Command-line client for the Berth self-hosted PaaS"
  homepage "https://github.com/evumi/homebrew-berth"
  version "0.5.24"

  on_macos do
    on_arm do
      url "https://releases.bunship.site/berth/v0.5.24/berth-darwin-arm64", using: :nounzip
      sha256 "257bc3b4f05ba3c75f106108c0f4ce4f5edc28f11db32f68c2abce18f3be46c7"
    end
    on_intel do
      url "https://releases.bunship.site/berth/v0.5.24/berth-darwin-amd64", using: :nounzip
      sha256 "b03b393728af2a3d1165b65c454b5b0059ab87122586173ab74f1d8009b16643"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.bunship.site/berth/v0.5.24/berth-linux-arm64", using: :nounzip
      sha256 "cc5fef68ad9a5ffc98ca688e9a49edbf9ab4184303916e5d2b2be8fde0c1c41e"
    end
    on_intel do
      url "https://releases.bunship.site/berth/v0.5.24/berth-linux-amd64", using: :nounzip
      sha256 "c62529451d832eeaeaf8d419c3e61e3ee2007f9b9fea0e6fe5b52c88243bf5df"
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
