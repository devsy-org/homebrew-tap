class Devsy < Formula
  desc "Standardized dev workspaces across Docker, Kubernetes, cloud, and SSH"
  homepage "https://www.devsy.sh"
  version "1.30.1"
  license "MPL-2.0"

  on_macos do
    on_arm do
      url "https://github.com/devsy-org/devsy/releases/download/v1.30.1/devsy-darwin-arm64-homebrew", using: :nounzip
      sha256 "9ea196cdb0f9f3e982d2b3ef0eb5ad61e9ddb0cb48f20f0fb6575bd3997fedb3"
    end
    on_intel do
      url "https://github.com/devsy-org/devsy/releases/download/v1.30.1/devsy-darwin-amd64-homebrew", using: :nounzip
      sha256 "8d6add09ede44d6e949ce38e5f779a69d36bc8d2a00cb5a7ce58ae323f8d20b6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/devsy-org/devsy/releases/download/v1.30.1/devsy-linux-arm64-homebrew", using: :nounzip
      sha256 "2401730b2774cd610066cf54f5bc4c391ad660e7e84ba5a25d03c381d41caa56"
    end
    on_intel do
      url "https://github.com/devsy-org/devsy/releases/download/v1.30.1/devsy-linux-amd64-homebrew", using: :nounzip
      sha256 "2258be706f141e43dd96c5bf56dcf205bbea73f6dd3436f9c0c9056ee0490ce8"
    end
  end

  def install
    bin.install Dir["devsy-*-homebrew"].first => "devsy"
  end

  test do
    system "#{bin}/devsy", "--version"
  end
end
