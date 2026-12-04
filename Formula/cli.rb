# Generated from a minisign-verified Berth release; do not edit.
class Cli < Formula
  desc "Command-line client for the Berth self-hosted PaaS"
  homepage "https://github.com/evumi/homebrew-berth"
  version "0.3.3"

  on_macos do
    on_arm do
      url "https://releases.bunship.site/berth/v0.3.3/berth-darwin-arm64", using: :nounzip
      sha256 "2763fac003ebfcb2ca69a08b9058b7b96559e4f3eff23498bf6d500767932dbe"
    end
    on_intel do
      url "https://releases.bunship.site/berth/v0.3.3/berth-darwin-amd64", using: :nounzip
      sha256 "1291ff310d33cb762697aee50290598604d7ff6cc39a20e0ef95b08b75d4c3e4"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.bunship.site/berth/v0.3.3/berth-linux-arm64", using: :nounzip
      sha256 "aba6aaca306f79636c3958aa3b1254d5092cc38fe748c1c6389e40151320f12f"
    end
    on_intel do
      url "https://releases.bunship.site/berth/v0.3.3/berth-linux-amd64", using: :nounzip
      sha256 "8c4eec381d46044113222f84bd1e805ac96ec9992f908fa749e73ef9b6443ec1"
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
