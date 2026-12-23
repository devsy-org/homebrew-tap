cask "devsy" do
  arch arm: "arm64", intel: "x64"

  version "1.30.1"
  sha256 arm:   "9fcedac5fb5753b95be51ca40e3708e0a1410e25453ab723800cbcaf5f19b7cd",
         intel: "1bb42baec941d378acb5ad4de3091680b60530f20d010da34cf2e63f975ef8b5"

  url "https://github.com/devsy-org/devsy/releases/download/v#{version}/Devsy_mac_#{arch}.dmg"
  name "Devsy"
  desc "Standardized dev workspaces across Docker, Kubernetes, cloud, and SSH"
  homepage "https://www.devsy.sh"

  app "Devsy.app"

  zap trash: [
    "~/Library/Application Support/Devsy",
    "~/Library/Logs/Devsy",
    "~/Library/Preferences/sh.devsy.app.plist",
    "~/Library/Saved Application State/sh.devsy.app.savedState",
  ]
end
