# Generated from a minisign-verified Berth release; do not edit.
class Cli < Formula
  desc "Command-line client for the Berth self-hosted PaaS"
  homepage "https://github.com/evumi/homebrew-berth"
  version "0.5.7"

  on_macos do
    on_arm do
      url "https://releases.bunship.site/berth/v0.5.7/berth-darwin-arm64", using: :nounzip
      sha256 "f98d790b23d6b7d6dc1e4f78a7cbbdcef0d369cfb9cb6271e24d346c30a1715c"
    end
    on_intel do
      url "https://releases.bunship.site/berth/v0.5.7/berth-darwin-amd64", using: :nounzip
      sha256 "83b35308fda666260d6b15e09d9892fc2affd9e28627f3031d4f64b258be0613"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.bunship.site/berth/v0.5.7/berth-linux-arm64", using: :nounzip
      sha256 "14f2085beab864a5093e7d5f191d8790879e7a95892190be97af17e086329526"
    end
    on_intel do
      url "https://releases.bunship.site/berth/v0.5.7/berth-linux-amd64", using: :nounzip
      sha256 "ce0090f5123aaaf64703ced2ae34be73cf8c06343c815110f0c5e712fb218145"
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
