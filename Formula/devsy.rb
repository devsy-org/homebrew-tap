class Devsy < Formula
  desc "Standardized dev workspaces across Docker, Kubernetes, cloud, and SSH"
  homepage "https://www.devsy.sh"
  version "1.35.1"
  license "MPL-2.0"

  on_macos do
    on_arm do
      url "https://github.com/devsy-org/devsy/releases/download/v1.35.1/devsy-darwin-arm64-homebrew-compressed.gz", using: :nounzip
      sha256 "2f95ba52a849402bd637c8e84c2e4677b7658ed9b891b95354526eea1f963eb9"
    end
    on_intel do
      url "https://github.com/devsy-org/devsy/releases/download/v1.35.1/devsy-darwin-amd64-homebrew-compressed.gz", using: :nounzip
      sha256 "4602273059f3ec2f9a9330e16e25d9ce8e67414d0a8b6a627cf0214ef35d4834"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/devsy-org/devsy/releases/download/v1.35.1/devsy-linux-arm64-homebrew-compressed.gz", using: :nounzip
      sha256 "7fb4b42e19acf1b7ce4a38fea5a5bf3e10dd4170c53c15bf4e85755679f9e4b8"
    end
    on_intel do
      url "https://github.com/devsy-org/devsy/releases/download/v1.35.1/devsy-linux-amd64-homebrew-compressed.gz", using: :nounzip
      sha256 "57863ce7dc3d2db57fbe7f15facf77c438e9562a15b1a946fefcf842b261b056"
    end
  end

  def install
    system "gunzip", Dir["devsy-*-homebrew-compressed.gz"].first
    bin.install Dir["devsy-*-homebrew-compressed"].first => "devsy"
  end

  test do
    system "#{bin}/devsy", "--version"
  end
end
