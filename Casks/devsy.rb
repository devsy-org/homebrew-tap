cask "devsy" do
  version "1.32.0"

  name "Devsy"
  desc "Standardized dev workspaces across Docker, Kubernetes, cloud, and SSH"
  homepage "https://www.devsy.sh"

  on_macos do
    arch arm: "arm64", intel: "x64"

    sha256 arm:   "d70f5c6fe6c1e5e9c92dc6a6026b2131ee57701bbd5d01fcf5c20feb0609cf9d",
           intel: "e112f8d112f97d36f20dc3ff1caee19ab44745ba9678e4c7d299e29fc3d31626"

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

    sha256 "bf0f59e598ea433fecafdbcb24ac2a30b4c99b0c1fd86bacbf7d107b48d4cc3c"

    url "https://github.com/devsy-org/devsy/releases/download/v#{version}/Devsy_linux_x86_64.AppImage"

    app_image "Devsy_linux_x86_64.AppImage", target: "Devsy.AppImage"

    zap trash: "~/.config/Devsy"
  end
end
