class Devsy < Formula
  desc "Standardized dev workspaces across Docker, Kubernetes, cloud, and SSH"
  homepage "https://www.devsy.sh"
  version "1.33.1"
  license "MPL-2.0"

  on_macos do
    on_arm do
      url "https://github.com/devsy-org/devsy/releases/download/v1.33.1/devsy-darwin-arm64-homebrew", using: :nounzip
      sha256 "8a2e3d716bfeb252d20704fd30ad344bb53b33a6723304afc4ed5d1fce4e31e8"
    end
    on_intel do
      url "https://github.com/devsy-org/devsy/releases/download/v1.33.1/devsy-darwin-amd64-homebrew", using: :nounzip
      sha256 "3cf15251a5d1b2c71caaa8c252600b4f1ae26a7cb0396766f44bb8371579e260"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/devsy-org/devsy/releases/download/v1.33.1/devsy-linux-arm64-homebrew", using: :nounzip
      sha256 "97dcd2d8622dfc799351b825213f8502cba5c1a8d94f19aa189e8f6193d1da6b"
    end
    on_intel do
      url "https://github.com/devsy-org/devsy/releases/download/v1.33.1/devsy-linux-amd64-homebrew", using: :nounzip
      sha256 "0803e4e1587f79ee61b0248086e83a0f379ee61b49defb997e6fc90c568c5882"
    end
  end

  def install
    bin.install Dir["devsy-*-homebrew"].first => "devsy"
  end

  test do
    system "#{bin}/devsy", "--version"
  end
end
