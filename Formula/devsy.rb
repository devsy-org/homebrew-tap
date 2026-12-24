class Devsy < Formula
  desc "Standardized dev workspaces across Docker, Kubernetes, cloud, and SSH"
  homepage "https://www.devsy.sh"
  version "1.31.0"
  license "MPL-2.0"

  on_macos do
    on_arm do
      url "https://github.com/devsy-org/devsy/releases/download/v1.31.0/devsy-darwin-arm64-homebrew", using: :nounzip
      sha256 "5afec649788f5290ec1704f0f85f82e69caf0903230f5610175b53d979f49abf"
    end
    on_intel do
      url "https://github.com/devsy-org/devsy/releases/download/v1.31.0/devsy-darwin-amd64-homebrew", using: :nounzip
      sha256 "e0bffad31d949d5db4333e09c1209035e49e19b10e5da734d12a3b8c0fd38388"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/devsy-org/devsy/releases/download/v1.31.0/devsy-linux-arm64-homebrew", using: :nounzip
      sha256 "aa022d28bea9e4a2e4c8ea580aa83643add1b644509b8742c6779f301e789430"
    end
    on_intel do
      url "https://github.com/devsy-org/devsy/releases/download/v1.31.0/devsy-linux-amd64-homebrew", using: :nounzip
      sha256 "ec0c05803beae5a1aa9c87ef1d0b04b635d73d75f1f4d67a2ccfc3d4651b3157"
    end
  end

  def install
    bin.install Dir["devsy-*-homebrew"].first => "devsy"
  end

  test do
    system "#{bin}/devsy", "--version"
  end
end
