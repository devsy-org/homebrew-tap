class Devsy < Formula
  desc "Standardized dev workspaces across Docker, Kubernetes, cloud, and SSH"
  homepage "https://www.devsy.sh"
  version "1.37.1"
  license "MPL-2.0"

  on_macos do
    on_arm do
      url "https://github.com/devsy-org/devsy/releases/download/v1.37.1/devsy-darwin-arm64-homebrew-compressed.gz", using: :nounzip
      sha256 "0c2fef3329cf2628e980b0ec80c2056316354c5786173984bdfe36611cb92de0"
    end
    on_intel do
      url "https://github.com/devsy-org/devsy/releases/download/v1.37.1/devsy-darwin-amd64-homebrew-compressed.gz", using: :nounzip
      sha256 "90a95a7ba07795fa1e4f31723710c9f575369229463e526a3acc963b4a502712"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/devsy-org/devsy/releases/download/v1.37.1/devsy-linux-arm64-homebrew-compressed.gz", using: :nounzip
      sha256 "80a657a810cd601309b35ff2cd55ff77f941c2593fbd6f4ff772462d4a2d51d7"
    end
    on_intel do
      url "https://github.com/devsy-org/devsy/releases/download/v1.37.1/devsy-linux-amd64-homebrew-compressed.gz", using: :nounzip
      sha256 "f758338fc1502e1da8fe1468e8560f5be54e7b567938c9642ff91a5e4dea72e5"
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
