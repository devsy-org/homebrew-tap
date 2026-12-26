class Devsy < Formula
  desc "Standardized dev workspaces across Docker, Kubernetes, cloud, and SSH"
  homepage "https://www.devsy.sh"
  version "1.34.0"
  license "MPL-2.0"

  on_macos do
    on_arm do
      url "https://github.com/devsy-org/devsy/releases/download/v1.34.0/devsy-darwin-arm64-homebrew-compressed.gz", using: :nounzip
      sha256 "a58dbbc0686f558039e58fc618187cd9e300bb399edad2b3c3e9e7413c63f2cc"
    end
    on_intel do
      url "https://github.com/devsy-org/devsy/releases/download/v1.34.0/devsy-darwin-amd64-homebrew-compressed.gz", using: :nounzip
      sha256 "e334d35b23e5856596aec75f54aaa0139689d57bbcec90c34478ab345479111f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/devsy-org/devsy/releases/download/v1.34.0/devsy-linux-arm64-homebrew-compressed.gz", using: :nounzip
      sha256 "835f1f1115dd19c193a8b30f33921d769472c55736fde4f97ff3deb470676a4b"
    end
    on_intel do
      url "https://github.com/devsy-org/devsy/releases/download/v1.34.0/devsy-linux-amd64-homebrew-compressed.gz", using: :nounzip
      sha256 "a1047bfb05cf773ad012d1e75b06569ab831bd5fe83996e3cbb66941dbad144f"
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
