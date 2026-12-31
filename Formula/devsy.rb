class Devsy < Formula
  desc "Standardized dev workspaces across Docker, Kubernetes, cloud, and SSH"
  homepage "https://www.devsy.sh"
  version "1.43.0"
  license "MPL-2.0"

  on_macos do
    on_arm do
      url "https://github.com/devsy-org/devsy/releases/download/v1.43.0/devsy-darwin-arm64-homebrew-compressed.gz", using: :nounzip
      sha256 "adb00b4950fbcd34331c0b2bb6ea9d61966d72c5bfcb58bf310d9d50dac2ca4f"
    end
    on_intel do
      url "https://github.com/devsy-org/devsy/releases/download/v1.43.0/devsy-darwin-amd64-homebrew-compressed.gz", using: :nounzip
      sha256 "2d3ca03bb8d1a85e500a9dbbcf6f3750b6e134f3ea5b6afe97bcb6d2aa203e91"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/devsy-org/devsy/releases/download/v1.43.0/devsy-linux-arm64-homebrew-compressed.gz", using: :nounzip
      sha256 "2cca70d7e8087a648984904568700b1feb8615f7b6f288d6578e760ddc2234e1"
    end
    on_intel do
      url "https://github.com/devsy-org/devsy/releases/download/v1.43.0/devsy-linux-amd64-homebrew-compressed.gz", using: :nounzip
      sha256 "a35f8e14bb282dda3243a1469467bdcedcb4fe99c0dda72e8617e147b98180a4"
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
