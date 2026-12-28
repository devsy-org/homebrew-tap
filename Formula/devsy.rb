class Devsy < Formula
  desc "Standardized dev workspaces across Docker, Kubernetes, cloud, and SSH"
  homepage "https://www.devsy.sh"
  version "1.37.0"
  license "MPL-2.0"

  on_macos do
    on_arm do
      url "https://github.com/devsy-org/devsy/releases/download/v1.37.0/devsy-darwin-arm64-homebrew-compressed.gz", using: :nounzip
      sha256 "3e1f814e7e151815e51213a4a538c6a5bbd8f73e4ae85b99a4fce6d113371854"
    end
    on_intel do
      url "https://github.com/devsy-org/devsy/releases/download/v1.37.0/devsy-darwin-amd64-homebrew-compressed.gz", using: :nounzip
      sha256 "35674bb47835af5ea452c7490fd0d2b6992357a5a8af7fbf032ee55ad3f4b9bb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/devsy-org/devsy/releases/download/v1.37.0/devsy-linux-arm64-homebrew-compressed.gz", using: :nounzip
      sha256 "6a4e9ce218173cf3f5e925599c5032cee183e99948380daea7e234fd04a49b87"
    end
    on_intel do
      url "https://github.com/devsy-org/devsy/releases/download/v1.37.0/devsy-linux-amd64-homebrew-compressed.gz", using: :nounzip
      sha256 "fd4530557c583a4f08278cfda535fc8fdc8f786492b4f24cbe08db4deb4e98b6"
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
