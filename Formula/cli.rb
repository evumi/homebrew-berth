# Generated from a minisign-verified Berth release; do not edit.
class Cli < Formula
  desc "Command-line client for the Berth self-hosted PaaS"
  homepage "https://github.com/evumi/homebrew-berth"
  version "0.5.19"

  on_macos do
    on_arm do
      url "https://releases.bunship.site/berth/v0.5.19/berth-darwin-arm64", using: :nounzip
      sha256 "2bca9d6601c745a7a761f04fa3dc43b58c01582153b75a0a442a2ed378bd6fe8"
    end
    on_intel do
      url "https://releases.bunship.site/berth/v0.5.19/berth-darwin-amd64", using: :nounzip
      sha256 "4bb27a3f9d7256a1789c6dfb41a3f089954305e709cb5550ff8214acc9a8533f"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.bunship.site/berth/v0.5.19/berth-linux-arm64", using: :nounzip
      sha256 "5ee41bc450c1ebdf0587d8b0089fb737c7094288c786f2acfd479d00160cf74d"
    end
    on_intel do
      url "https://releases.bunship.site/berth/v0.5.19/berth-linux-amd64", using: :nounzip
      sha256 "0aadd0ff5a407d75f2d5c0be20ceac4924ec877d1251105585a261fe161e39ba"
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
