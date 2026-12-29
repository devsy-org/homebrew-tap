class Devsy < Formula
  desc "Standardized dev workspaces across Docker, Kubernetes, cloud, and SSH"
  homepage "https://www.devsy.sh"
  version "1.38.0"
  license "MPL-2.0"

  on_macos do
    on_arm do
      url "https://github.com/devsy-org/devsy/releases/download/v1.38.0/devsy-darwin-arm64-homebrew-compressed.gz", using: :nounzip
      sha256 "65073ec111d9be606f305c79612d8283645d5fe11c6b849134c44fff68bf8474"
    end
    on_intel do
      url "https://github.com/devsy-org/devsy/releases/download/v1.38.0/devsy-darwin-amd64-homebrew-compressed.gz", using: :nounzip
      sha256 "e41be56b482457bd046d8036de64f93a64664382fbfebef544c7310913cb22f9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/devsy-org/devsy/releases/download/v1.38.0/devsy-linux-arm64-homebrew-compressed.gz", using: :nounzip
      sha256 "dec2c3afe7ef2f60d5be585662b4a80a082250ddf508b1c6ef32fd9ce8ee0530"
    end
    on_intel do
      url "https://github.com/devsy-org/devsy/releases/download/v1.38.0/devsy-linux-amd64-homebrew-compressed.gz", using: :nounzip
      sha256 "e0a189272caade00bb5cbd7d74464a9bf740c07c63a424cb0c87948954ff8d52"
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
