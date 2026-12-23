class Devsy < Formula
  desc "Standardized dev workspaces across Docker, Kubernetes, cloud, and SSH"
  homepage "https://www.devsy.sh"
  version "1.30.2"
  license "MPL-2.0"

  on_macos do
    on_arm do
      url "https://github.com/devsy-org/devsy/releases/download/v1.30.2/devsy-darwin-arm64-homebrew", using: :nounzip
      sha256 "94ba8aa6c0919caf782b8354b7f667da8c900fbe7c2c3101c165b06679a02b3b"
    end
    on_intel do
      url "https://github.com/devsy-org/devsy/releases/download/v1.30.2/devsy-darwin-amd64-homebrew", using: :nounzip
      sha256 "d944e8c33aaf39ffc142fb0607a5326278498059218f9d3962560dba64e64f76"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/devsy-org/devsy/releases/download/v1.30.2/devsy-linux-arm64-homebrew", using: :nounzip
      sha256 "38aaef5a74c671d48292d63864113d23a25bfe4faced04b5202fa56311d3cb0c"
    end
    on_intel do
      url "https://github.com/devsy-org/devsy/releases/download/v1.30.2/devsy-linux-amd64-homebrew", using: :nounzip
      sha256 "860b7e3962d96470d4f8b20d81df3c21182bc4bc8171efadb8d32e816d703fa9"
    end
  end

  def install
    bin.install Dir["devsy-*-homebrew"].first => "devsy"
  end

  test do
    system "#{bin}/devsy", "--version"
  end
end
