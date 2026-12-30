class Devsy < Formula
  desc "Standardized dev workspaces across Docker, Kubernetes, cloud, and SSH"
  homepage "https://www.devsy.sh"
  version "1.41.0"
  license "MPL-2.0"

  on_macos do
    on_arm do
      url "https://github.com/devsy-org/devsy/releases/download/v1.41.0/devsy-darwin-arm64-homebrew-compressed.gz", using: :nounzip
      sha256 "80d81a78bb6f223b1312adfa830727ee8b9bfd907d7a354269d2af87efe2f9f6"
    end
    on_intel do
      url "https://github.com/devsy-org/devsy/releases/download/v1.41.0/devsy-darwin-amd64-homebrew-compressed.gz", using: :nounzip
      sha256 "c178a8019f0c823078af8eeb4e0b3710a7196c732262e5bc53e3feb754cc5ef6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/devsy-org/devsy/releases/download/v1.41.0/devsy-linux-arm64-homebrew-compressed.gz", using: :nounzip
      sha256 "627754e306f409d1dae580c7ebc0fa0b1cd222dd9646ac27e843013a7575c3ba"
    end
    on_intel do
      url "https://github.com/devsy-org/devsy/releases/download/v1.41.0/devsy-linux-amd64-homebrew-compressed.gz", using: :nounzip
      sha256 "a4d2c5cbd56ab53c936c140e5da7f83924d6fb0cb93c712973f46f31801b5ccc"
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
