class Devsy < Formula
  desc "Standardized dev workspaces across Docker, Kubernetes, cloud, and SSH"
  homepage "https://www.devsy.sh"
  version "1.35.0"
  license "MPL-2.0"

  on_macos do
    on_arm do
      url "https://github.com/devsy-org/devsy/releases/download/v1.35.0/devsy-darwin-arm64-homebrew-compressed.gz", using: :nounzip
      sha256 "ecc8c646743e793e95be65189e1218eda74ae0b1f4788e09c342dd2e17e9bbb1"
    end
    on_intel do
      url "https://github.com/devsy-org/devsy/releases/download/v1.35.0/devsy-darwin-amd64-homebrew-compressed.gz", using: :nounzip
      sha256 "5b392c62a3a6d842daba367885e34f339a7efa7f5d3ef249318c329144c654aa"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/devsy-org/devsy/releases/download/v1.35.0/devsy-linux-arm64-homebrew-compressed.gz", using: :nounzip
      sha256 "3ac5670e42f974d43f15a76c686be251e8148d876c1a5d62e703eceaa6a6ebe0"
    end
    on_intel do
      url "https://github.com/devsy-org/devsy/releases/download/v1.35.0/devsy-linux-amd64-homebrew-compressed.gz", using: :nounzip
      sha256 "987b0e19e739ea91f93ec5660085a9325c9c59c19e15ebbc3d23238f06e51ff9"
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
