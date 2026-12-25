class Devsy < Formula
  desc "Standardized dev workspaces across Docker, Kubernetes, cloud, and SSH"
  homepage "https://www.devsy.sh"
  version "1.32.0"
  license "MPL-2.0"

  on_macos do
    on_arm do
      url "https://github.com/devsy-org/devsy/releases/download/v1.32.0/devsy-darwin-arm64-homebrew", using: :nounzip
      sha256 "4afc16ca72e4512e05996b40fd90e5181554e2cbb8b487dde0815966d78cb8ec"
    end
    on_intel do
      url "https://github.com/devsy-org/devsy/releases/download/v1.32.0/devsy-darwin-amd64-homebrew", using: :nounzip
      sha256 "199cbfa9cff82a51528bd03efd7f51078b9db0ebce3837eff92b8f95fc3b8d9b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/devsy-org/devsy/releases/download/v1.32.0/devsy-linux-arm64-homebrew", using: :nounzip
      sha256 "04253cbe21d61633d36076190d74a9b20419034c5b030f0d759019ef6ef71b1d"
    end
    on_intel do
      url "https://github.com/devsy-org/devsy/releases/download/v1.32.0/devsy-linux-amd64-homebrew", using: :nounzip
      sha256 "25caabd4cdee2db9b4c17edc85a17c82c8f11cc46d6b8df1b8ba39d589d5d058"
    end
  end

  def install
    bin.install Dir["devsy-*-homebrew"].first => "devsy"
  end

  test do
    system "#{bin}/devsy", "--version"
  end
end
