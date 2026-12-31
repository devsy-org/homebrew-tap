class Devsy < Formula
  desc "Standardized dev workspaces across Docker, Kubernetes, cloud, and SSH"
  homepage "https://www.devsy.sh"
  version "1.42.0"
  license "MPL-2.0"

  on_macos do
    on_arm do
      url "https://github.com/devsy-org/devsy/releases/download/v1.42.0/devsy-darwin-arm64-homebrew-compressed.gz", using: :nounzip
      sha256 "f7cdb47b4752613b4a144229760fa54bfc59016a14f49aee73d5c1f8385e9ba9"
    end
    on_intel do
      url "https://github.com/devsy-org/devsy/releases/download/v1.42.0/devsy-darwin-amd64-homebrew-compressed.gz", using: :nounzip
      sha256 "1c7e685d2506644db045c2649bdf8460b0a9744dd216a9c518cb803fdc4b9b92"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/devsy-org/devsy/releases/download/v1.42.0/devsy-linux-arm64-homebrew-compressed.gz", using: :nounzip
      sha256 "6e346a2778e27c73b12084a2133e0b10c30ebaa2d7a15d47b0915c72e6ea0e47"
    end
    on_intel do
      url "https://github.com/devsy-org/devsy/releases/download/v1.42.0/devsy-linux-amd64-homebrew-compressed.gz", using: :nounzip
      sha256 "39709cbabcc6d9a3f45a2d24a7a80e1415fcaf6f019a2a84bd9f52abf65b24e5"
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
