class Devsy < Formula
  desc "Standardized dev workspaces across Docker, Kubernetes, cloud, and SSH"
  homepage "https://www.devsy.sh"
  version "1.46.0"
  license "MPL-2.0"

  on_macos do
    on_arm do
      url "https://github.com/devsy-org/devsy/releases/download/v1.46.0/devsy-darwin-arm64-homebrew-compressed.gz", using: :nounzip
      sha256 "b0d4e668e96271031e7391fd46cff52908d9ccebec0544fb9441517c4e32e34b"
    end
    on_intel do
      url "https://github.com/devsy-org/devsy/releases/download/v1.46.0/devsy-darwin-amd64-homebrew-compressed.gz", using: :nounzip
      sha256 "e90e55ab43765cb5bbadb629f4d90312e804c0949427d6ad7a8391a733c4d09f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/devsy-org/devsy/releases/download/v1.46.0/devsy-linux-arm64-homebrew-compressed.gz", using: :nounzip
      sha256 "86ba34e1ce5687ff433371a6f47bc870284fb115b8e9ce84fe0ffa22dfe219f3"
    end
    on_intel do
      url "https://github.com/devsy-org/devsy/releases/download/v1.46.0/devsy-linux-amd64-homebrew-compressed.gz", using: :nounzip
      sha256 "e4127510ca3b02bfeaa8931ced9b2e16592f0804c10f10f860a5817681c4dc31"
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
