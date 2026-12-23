class Devsy < Formula
  desc "Standardized dev workspaces across Docker, Kubernetes, cloud, and SSH"
  homepage "https://www.devsy.sh"
  version "1.30.0"
  license "MPL-2.0"

  on_macos do
    on_arm do
      url "https://github.com/devsy-org/devsy/releases/download/v1.30.0/devsy-darwin-arm64-homebrew", using: :nounzip
      sha256 "3dbaa0db869a9046be0716d5fd47aade111d90b33f340577b1ee8f43272d70f9"
    end
    on_intel do
      url "https://github.com/devsy-org/devsy/releases/download/v1.30.0/devsy-darwin-amd64-homebrew", using: :nounzip
      sha256 "538fd4912d77f9259e8fa1f955ae70ceb3314c9ca636f52ef6a82d0819c7e127"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/devsy-org/devsy/releases/download/v1.30.0/devsy-linux-arm64-homebrew", using: :nounzip
      sha256 "848abb223142284dc5008294b299d2301c7722c6ce831f2d5bb41c5b3058f8fe"
    end
    on_intel do
      url "https://github.com/devsy-org/devsy/releases/download/v1.30.0/devsy-linux-amd64-homebrew", using: :nounzip
      sha256 "107fbddb1662cf390e88f32a0a8ba79886e0d3ba48ad1a9ce9aa58f92b393dc5"
    end
  end

  def install
    bin.install Dir["devsy-*-homebrew"].first => "devsy"
  end

  test do
    system "#{bin}/devsy", "--version"
  end
end
