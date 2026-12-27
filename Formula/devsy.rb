class Devsy < Formula
  desc "Standardized dev workspaces across Docker, Kubernetes, cloud, and SSH"
  homepage "https://www.devsy.sh"
  version "1.36.0"
  license "MPL-2.0"

  on_macos do
    on_arm do
      url "https://github.com/devsy-org/devsy/releases/download/v1.36.0/devsy-darwin-arm64-homebrew-compressed.gz", using: :nounzip
      sha256 "f4d1420715c806198e42ecd419a7e79a94207e7910bd68c20f019c84a36f8fcb"
    end
    on_intel do
      url "https://github.com/devsy-org/devsy/releases/download/v1.36.0/devsy-darwin-amd64-homebrew-compressed.gz", using: :nounzip
      sha256 "56e4282e5cf2a79e535ab8041b0338df2b97a76c73ad51e415cb7586014bd777"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/devsy-org/devsy/releases/download/v1.36.0/devsy-linux-arm64-homebrew-compressed.gz", using: :nounzip
      sha256 "1b58e9b9d3cc86720cc7a557bc30e9432c3fe4a8fc5aeef37409a9d4f50bb2dd"
    end
    on_intel do
      url "https://github.com/devsy-org/devsy/releases/download/v1.36.0/devsy-linux-amd64-homebrew-compressed.gz", using: :nounzip
      sha256 "7a92a64adeea38bb0b92b116a2091fa4073dbae4d9adc4d5932c73a52e6c6c67"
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
