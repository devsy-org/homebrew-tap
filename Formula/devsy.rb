class Devsy < Formula
  desc "Standardized dev workspaces across Docker, Kubernetes, cloud, and SSH"
  homepage "https://www.devsy.sh"
  version "1.33.0"
  license "MPL-2.0"

  on_macos do
    on_arm do
      url "https://github.com/devsy-org/devsy/releases/download/v1.33.0/devsy-darwin-arm64-homebrew", using: :nounzip
      sha256 "aaf3a5faf18c6a9ab43df3cab83ffa221fe8fd105924f871b26fec28cc3bf7e0"
    end
    on_intel do
      url "https://github.com/devsy-org/devsy/releases/download/v1.33.0/devsy-darwin-amd64-homebrew", using: :nounzip
      sha256 "823976a107c47e740a840c9f1c1272dffaa6210432e94d46de3e53e3bc499334"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/devsy-org/devsy/releases/download/v1.33.0/devsy-linux-arm64-homebrew", using: :nounzip
      sha256 "c6fa435442c2aff4b481d056a0c38784e39f9b828c7eaee5f6e267ddff37d67d"
    end
    on_intel do
      url "https://github.com/devsy-org/devsy/releases/download/v1.33.0/devsy-linux-amd64-homebrew", using: :nounzip
      sha256 "39e73bc5b821b69e115577adbe1fa0940ea9834451b89733f402ea66d8af880d"
    end
  end

  def install
    bin.install Dir["devsy-*-homebrew"].first => "devsy"
  end

  test do
    system "#{bin}/devsy", "--version"
  end
end
