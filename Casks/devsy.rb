cask "devsy" do
  arch arm: "arm64", intel: "x64"

  version "1.29.0"
  sha256 arm:   "966fb3ec8cff67865d8201e5bb4a6c87080849f51af6127130e0dfa5f0cc8fac",
         intel: "71a7dc71b3b01f763bb21a3abdf16b28a87d45a56764f71a8551315f5c552a81"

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
