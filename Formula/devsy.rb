class Devsy < Formula
  desc "Standardized dev workspaces across Docker, Kubernetes, cloud, and SSH"
  homepage "https://www.devsy.sh"
  version "1.29.0"
  license "MPL-2.0"

  on_macos do
    on_arm do
      url "https://github.com/devsy-org/devsy/releases/download/v1.29.0/devsy-darwin-arm64-homebrew", using: :nounzip
      sha256 "7100b7179ba2534433652d6dafcb2a371d550b46801842ad31286010fd67826c"
    end
    on_intel do
      url "https://github.com/devsy-org/devsy/releases/download/v1.29.0/devsy-darwin-amd64-homebrew", using: :nounzip
      sha256 "6a178905b9f6ad0c897eaaa9edd86ceac929a1efc01c0a2c18c8fce503b003d2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/devsy-org/devsy/releases/download/v1.29.0/devsy-linux-arm64-homebrew", using: :nounzip
      sha256 "28e4e498c677d1e190c1ab9991dca0fb381092fa2e4591922c66c292e47e450d"
    end
    on_intel do
      url "https://github.com/devsy-org/devsy/releases/download/v1.29.0/devsy-linux-amd64-homebrew", using: :nounzip
      sha256 "d8cdda7d430b5a824f9e4304a4eb71cd0c557d67490c3e8ac92d71f38dda7677"
    end
  end

  def install
    bin.install Dir["devsy-*-homebrew"].first => "devsy"
  end

  test do
    system "#{bin}/devsy", "--version"
  end
end
