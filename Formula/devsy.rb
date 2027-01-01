class Devsy < Formula
  desc "Standardized dev workspaces across Docker, Kubernetes, cloud, and SSH"
  homepage "https://www.devsy.sh"
  version "1.45.0"
  license "MPL-2.0"

  on_macos do
    on_arm do
      url "https://github.com/devsy-org/devsy/releases/download/v1.45.0/devsy-darwin-arm64-homebrew-compressed.gz", using: :nounzip
      sha256 "1512cf92ab044ffbde2eb56ec8396f13cac6704b01d081066b4b34d63b1c0095"
    end
    on_intel do
      url "https://github.com/devsy-org/devsy/releases/download/v1.45.0/devsy-darwin-amd64-homebrew-compressed.gz", using: :nounzip
      sha256 "363edbcbc559d43f05da033393633a578744c7e0ab90a6dd1d7151721fb244fe"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/devsy-org/devsy/releases/download/v1.45.0/devsy-linux-arm64-homebrew-compressed.gz", using: :nounzip
      sha256 "542cba4722c98f1b5dc153fc385a0aa6530ec9e2273f357b6b7b12f375929ba3"
    end
    on_intel do
      url "https://github.com/devsy-org/devsy/releases/download/v1.45.0/devsy-linux-amd64-homebrew-compressed.gz", using: :nounzip
      sha256 "1855c1614f43a42109b5019b23db12ee92defc6de3d5c30feb245e07df751a5d"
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
