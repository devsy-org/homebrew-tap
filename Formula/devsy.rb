class Devsy < Formula
  desc "Standardized dev workspaces across Docker, Kubernetes, cloud, and SSH"
  homepage "https://www.devsy.sh"
  version "1.47.0"
  license "MPL-2.0"

  on_macos do
    on_arm do
      url "https://github.com/devsy-org/devsy/releases/download/v1.47.0/devsy-darwin-arm64-homebrew-compressed.gz", using: :nounzip
      sha256 "dac7114c01d8b8312e1c16b4511888d41c8eab65f0f43d9f592ea2720d146ac1"
    end
    on_intel do
      url "https://github.com/devsy-org/devsy/releases/download/v1.47.0/devsy-darwin-amd64-homebrew-compressed.gz", using: :nounzip
      sha256 "1d7c94218e787332c1205d700f0cbfcc71f622ea120a9264309e63a0a5d8186b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/devsy-org/devsy/releases/download/v1.47.0/devsy-linux-arm64-homebrew-compressed.gz", using: :nounzip
      sha256 "bc3500abb114dc5c63616b2fd8a5408a2de8c6a556c1632eca3a9e0f8174b201"
    end
    on_intel do
      url "https://github.com/devsy-org/devsy/releases/download/v1.47.0/devsy-linux-amd64-homebrew-compressed.gz", using: :nounzip
      sha256 "599d0b9da52ae90d0ea8a02b6aa46bdced5603870f5441d09698abed1954fc5d"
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
