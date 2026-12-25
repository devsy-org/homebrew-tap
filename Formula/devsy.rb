class Devsy < Formula
  desc "Standardized dev workspaces across Docker, Kubernetes, cloud, and SSH"
  homepage "https://www.devsy.sh"
  version "1.33.2"
  license "MPL-2.0"

  on_macos do
    on_arm do
      url "https://github.com/devsy-org/devsy/releases/download/v1.33.2/devsy-darwin-arm64-homebrew", using: :nounzip
      sha256 "5c752d56dabf52c954e2bc5138bab9141da4c0dda59aabae1e4e108432a9fb6f"
    end
    on_intel do
      url "https://github.com/devsy-org/devsy/releases/download/v1.33.2/devsy-darwin-amd64-homebrew", using: :nounzip
      sha256 "bfb6eedcb5b8a567c8b0d52a8f69e417b4fe5826d27d7dd032f5b6ba2868e3ff"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/devsy-org/devsy/releases/download/v1.33.2/devsy-linux-arm64-homebrew", using: :nounzip
      sha256 "2fc201a1f1d54204747199c49026cc2b0f42142924bbf32afc21a63998189a29"
    end
    on_intel do
      url "https://github.com/devsy-org/devsy/releases/download/v1.33.2/devsy-linux-amd64-homebrew", using: :nounzip
      sha256 "dce5538e9cac07d63491b745037041604bffcff4c833f3349dd9f1980c05df21"
    end
  end

  def install
    bin.install Dir["devsy-*-homebrew"].first => "devsy"
  end

  test do
    system "#{bin}/devsy", "--version"
  end
end
