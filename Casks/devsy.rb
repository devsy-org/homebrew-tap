cask "devsy" do
  version "1.45.0"

  name "Devsy"
  desc "Standardized dev workspaces across Docker, Kubernetes, cloud, and SSH"
  homepage "https://www.devsy.sh"

  on_macos do
    arch arm: "arm64", intel: "x64"

    sha256 arm:   "b46ca499175c8c3c62f0afc4a3774301b7415f9952d60300f5ea6d8a1ae97bda",
           intel: "2f4a3159f7e1b1713bf66dad82b1a7492a2c85d7d69c82477f1ce884ab223df7"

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

    sha256 "4b493c4b5e47a291fc8fcaa03546dbaa773fd18eb2a248ef73da5b48a67b2163"

    url "https://github.com/devsy-org/devsy/releases/download/v#{version}/Devsy_linux_x86_64.AppImage"

    app_image "Devsy_linux_x86_64.AppImage", target: "Devsy.AppImage"

    zap trash: "~/.config/Devsy"
  end
end
