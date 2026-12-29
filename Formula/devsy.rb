class Devsy < Formula
  desc "Standardized dev workspaces across Docker, Kubernetes, cloud, and SSH"
  homepage "https://www.devsy.sh"
  version "1.39.0"
  license "MPL-2.0"

  on_macos do
    on_arm do
      url "https://github.com/devsy-org/devsy/releases/download/v1.39.0/devsy-darwin-arm64-homebrew-compressed.gz", using: :nounzip
      sha256 "66ea461ed80b041889bf8ceb3edf80c4c2893c34d88662b28392c984b8fe8f22"
    end
    on_intel do
      url "https://github.com/devsy-org/devsy/releases/download/v1.39.0/devsy-darwin-amd64-homebrew-compressed.gz", using: :nounzip
      sha256 "bdb1f2b99263b39ed5cfe6b54fb6db34ca5a0032b385cfe7ba551bd653a7a732"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/devsy-org/devsy/releases/download/v1.39.0/devsy-linux-arm64-homebrew-compressed.gz", using: :nounzip
      sha256 "86210a332ded4d21b5a7ece747e8d631a3f87c5b6ad3c440786210e4c768a059"
    end
    on_intel do
      url "https://github.com/devsy-org/devsy/releases/download/v1.39.0/devsy-linux-amd64-homebrew-compressed.gz", using: :nounzip
      sha256 "b83817f482c1e900b959e5773121031ec5958ada982bd8f9e76f20154d00061d"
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
