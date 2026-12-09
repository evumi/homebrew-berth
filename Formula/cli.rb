# Generated from a minisign-verified Berth release; do not edit.
class Cli < Formula
  desc "Command-line client for the Berth self-hosted PaaS"
  homepage "https://github.com/evumi/homebrew-berth"
  version "0.5.0"

  on_macos do
    on_arm do
      url "https://releases.bunship.site/berth/v0.5.0/berth-darwin-arm64", using: :nounzip
      sha256 "3276df3d36dbc4c1abccb7530da31387b50f1a9ae38f9399747287b8abbe2781"
    end
    on_intel do
      url "https://releases.bunship.site/berth/v0.5.0/berth-darwin-amd64", using: :nounzip
      sha256 "c663f5cfde5c0e06455e95cdac47eca65811015484506ed3cf788725baa1ed99"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.bunship.site/berth/v0.5.0/berth-linux-arm64", using: :nounzip
      sha256 "b65c55c1861b19836da3aa60266987aab175121ebb986917c09a2d9cbdb941aa"
    end
    on_intel do
      url "https://releases.bunship.site/berth/v0.5.0/berth-linux-amd64", using: :nounzip
      sha256 "921f0d8c938e55a2b2765585e3f44bd6272df03611f145f916ca8b9475754299"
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
