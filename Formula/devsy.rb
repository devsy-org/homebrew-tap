class Devsy < Formula
  desc "Standardized dev workspaces across Docker, Kubernetes, cloud, and SSH"
  homepage "https://www.devsy.sh"
  version "1.44.0"
  license "MPL-2.0"

  on_macos do
    on_arm do
      url "https://github.com/devsy-org/devsy/releases/download/v1.44.0/devsy-darwin-arm64-homebrew-compressed.gz", using: :nounzip
      sha256 "518abed1b913277f675d87bc73de69e308780d16770139f11bfd4aa3bb0ddf45"
    end
    on_intel do
      url "https://github.com/devsy-org/devsy/releases/download/v1.44.0/devsy-darwin-amd64-homebrew-compressed.gz", using: :nounzip
      sha256 "370a04034f7fef61d98ba1f846b26b534afa2298262e1fc81b45902cc2345de6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/devsy-org/devsy/releases/download/v1.44.0/devsy-linux-arm64-homebrew-compressed.gz", using: :nounzip
      sha256 "38712f9bf6a0710ab0db16af5456daa5a0f4d49e8b00a8870019a942d5ef2412"
    end
    on_intel do
      url "https://github.com/devsy-org/devsy/releases/download/v1.44.0/devsy-linux-amd64-homebrew-compressed.gz", using: :nounzip
      sha256 "260aa3d7f2f42db2090f6ace2c101ca251af07f3dabb607f4b4989e7ea30a17d"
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
