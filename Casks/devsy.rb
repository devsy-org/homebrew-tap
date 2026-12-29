cask "devsy" do
  version "1.39.0"

  name "Devsy"
  desc "Standardized dev workspaces across Docker, Kubernetes, cloud, and SSH"
  homepage "https://www.devsy.sh"

  on_macos do
    arch arm: "arm64", intel: "x64"

    sha256 arm:   "b719f598e5a84039455823040993e6889509221770f9563379ec837fda794edd",
           intel: "e21f0a1de8083d1dcbc20fc3fca80ca9475067219e00582054b3e30db027e0bb"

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

    sha256 "8a264092bf0124e62ced4a311568f0deba9be8f7bc0e526e017c2a9110baa632"

    url "https://github.com/devsy-org/devsy/releases/download/v#{version}/Devsy_linux_x86_64.AppImage"

    app_image "Devsy_linux_x86_64.AppImage", target: "Devsy.AppImage"

    zap trash: "~/.config/Devsy"
  end
end
