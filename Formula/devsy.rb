class Devsy < Formula
  desc "Standardized dev workspaces across Docker, Kubernetes, cloud, and SSH"
  homepage "https://www.devsy.sh"
  version "1.31.1"
  license "MPL-2.0"

  on_macos do
    on_arm do
      url "https://github.com/devsy-org/devsy/releases/download/v1.31.1/devsy-darwin-arm64-homebrew", using: :nounzip
      sha256 "989d223dd60c6b78124f4e6366481dd8d8b97d4cf24213c4a57af8d61302d4f4"
    end
    on_intel do
      url "https://github.com/devsy-org/devsy/releases/download/v1.31.1/devsy-darwin-amd64-homebrew", using: :nounzip
      sha256 "56da733fc50684989ccda55cf2658c1c4c88c9f9221975267551cf00514ae8a7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/devsy-org/devsy/releases/download/v1.31.1/devsy-linux-arm64-homebrew", using: :nounzip
      sha256 "fccb743d22c6d340efe596c3657a53f9ef7d77eae5cc43328c63aff1ff582c3b"
    end
    on_intel do
      url "https://github.com/devsy-org/devsy/releases/download/v1.31.1/devsy-linux-amd64-homebrew", using: :nounzip
      sha256 "5507fbaf9dc679a2997d848fde06748cfbd5c3cd938e4b15e28da2d8b6a8a7d1"
    end
  end

  def install
    bin.install Dir["devsy-*-homebrew"].first => "devsy"
  end

  test do
    system "#{bin}/devsy", "--version"
  end
end
