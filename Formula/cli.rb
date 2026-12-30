# Generated from a minisign-verified Berth release; do not edit.
class Cli < Formula
  desc "Command-line client for the Berth self-hosted PaaS"
  homepage "https://github.com/evumi/homebrew-berth"
  version "0.5.22"

  on_macos do
    on_arm do
      url "https://releases.bunship.site/berth/v0.5.22/berth-darwin-arm64", using: :nounzip
      sha256 "f3a49e016ee5eeac6769315aed673ce083a241e9ae1933432be5091249912434"
    end
    on_intel do
      url "https://releases.bunship.site/berth/v0.5.22/berth-darwin-amd64", using: :nounzip
      sha256 "4bf7a5d7e3c33b5efec6f6c216ce27c999992f66b65d9d26b209cb408f860568"
    end
  end

  on_linux do
    on_arm do
      url "https://releases.bunship.site/berth/v0.5.22/berth-linux-arm64", using: :nounzip
      sha256 "9bda3a05de2120a5a318e1cb25537c85e2819984aa0e0c9377489beae6180b8c"
    end
    on_intel do
      url "https://releases.bunship.site/berth/v0.5.22/berth-linux-amd64", using: :nounzip
      sha256 "aa5f010692bf8cc73339ecffe90077c248dc23cfb53d89c4e08651a780d3ead3"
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
