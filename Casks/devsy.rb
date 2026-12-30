cask "devsy" do
  version "1.40.0"

  name "Devsy"
  desc "Standardized dev workspaces across Docker, Kubernetes, cloud, and SSH"
  homepage "https://www.devsy.sh"

  on_macos do
    arch arm: "arm64", intel: "x64"

    sha256 arm:   "9368c5714f1ea315f49608d151fa3006e6618b157fbfbdc298e0d5e5a8b97c50",
           intel: "bb466a334cdbdd8c4ea7e22a7c755c811ae0ef8b859041eb52fab15fef687dfa"

    url "https://github.com/devsy-org/devsy/releases/download/v#{version}/Devsy_mac_#{arch}.dmg"

    app "Devsy.app"

    zap trash: [
      "~/Library/Application Support/Devsy",
      "~/Library/Logs/Devsy",
      "~/Library/Preferences/sh.devsy.app.plist",
      "~/Library/Saved Application State/sh.devsy.app.savedState",
    ]
  end

  on_linux do
    depends_on arch: :x86_64

    sha256 "016eea6d0a7aba94e50d3153c6943e74b76b7cbe03a3f8b8d03592ca1a731e86"

    url "https://github.com/devsy-org/devsy/releases/download/v#{version}/Devsy_linux_x86_64.AppImage"

    app_image "Devsy_linux_x86_64.AppImage", target: "Devsy.AppImage"

    zap trash: "~/.config/Devsy"
  end
end
