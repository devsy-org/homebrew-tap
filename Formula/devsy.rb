class Devsy < Formula
  desc "Standardized dev workspaces across Docker, Kubernetes, cloud, and SSH"
  homepage "https://www.devsy.sh"
  version "1.40.0"
  license "MPL-2.0"

  on_macos do
    on_arm do
      url "https://github.com/devsy-org/devsy/releases/download/v1.40.0/devsy-darwin-arm64-homebrew-compressed.gz", using: :nounzip
      sha256 "ad4b4968e69f39e2ecc14a79ef38335e8df7438c92f70b0587dec668e3399a50"
    end
    on_intel do
      url "https://github.com/devsy-org/devsy/releases/download/v1.40.0/devsy-darwin-amd64-homebrew-compressed.gz", using: :nounzip
      sha256 "280acd7b8aeb2ad086493d7a236609de8161eda9683dad665d39f3da8e63eb13"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/devsy-org/devsy/releases/download/v1.40.0/devsy-linux-arm64-homebrew-compressed.gz", using: :nounzip
      sha256 "e99220fe8f4e8d7d56428443156defa7e9c43346eb71a21df2474a777637a708"
    end
    on_intel do
      url "https://github.com/devsy-org/devsy/releases/download/v1.40.0/devsy-linux-amd64-homebrew-compressed.gz", using: :nounzip
      sha256 "5472016dce5d68b0f3340997a552eb33e98998c6b36b829dc87c3c827689a7ab"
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
