# Generated from a minisign-verified Berth release; do not edit.
class Cli < Formula
  desc "Command-line client for the Berth self-hosted PaaS"
  homepage "https://github.com/evumi/homebrew-berth"
  version "0.5.18"

  on_macos do
    on_arm do
      url "https://releases.bunship.site/berth/v0.5.18/berth-darwin-arm64", using: :nounzip
      sha256 "46421d0aaaafabf67764411a6528cff93b7fb26bcc8e8a2607eb0562876c20bd"
    end
    on_intel do
      url "https://releases.bunship.site/berth/v0.5.18/berth-darwin-amd64", using: :nounzip
      sha256 "60031a2a9fb4e57c237e65f1e14a5c8398fddee3cd43924486f09867ef859d86"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.bunship.site/berth/v0.5.18/berth-linux-arm64", using: :nounzip
      sha256 "83256c75b746cbf557abfab29530f2cfa845b873690e8516c5a67b89a771d689"
    end
    on_intel do
      url "https://releases.bunship.site/berth/v0.5.18/berth-linux-amd64", using: :nounzip
      sha256 "53091939b7ef720855aa87cfd393140713238da854f58bec79fe9679ef63a165"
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
