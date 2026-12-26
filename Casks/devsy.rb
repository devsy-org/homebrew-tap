cask "devsy" do
  version "1.34.0"

  name "Devsy"
  desc "Standardized dev workspaces across Docker, Kubernetes, cloud, and SSH"
  homepage "https://www.devsy.sh"

  on_macos do
    arch arm: "arm64", intel: "x64"

    sha256 arm:   "b8e1e87e160d2f85a6c732375ab6da8d3647e3c86bed2bae72e243e73506af10",
           intel: "a4ece4a8db8b9adf1f6a7845b9d04c607bf6af3bcd54d8bde2c5cb850ecf34a2"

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

    sha256 "42c3b97817aca6e3f68506505e585131b72dc1b79725e56d5e18b52ddccc5bf8"

    url "https://github.com/devsy-org/devsy/releases/download/v#{version}/Devsy_linux_x86_64.AppImage"

    app_image "Devsy_linux_x86_64.AppImage", target: "Devsy.AppImage"

    zap trash: "~/.config/Devsy"
  end
end
