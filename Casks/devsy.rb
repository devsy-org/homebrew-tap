cask "devsy" do
  arch arm: "arm64", intel: "x64"

  version "1.30.0"
  sha256 arm:   "823bbf0701566765ac05525b22035513a10da990c4e566a701a5db4f0c50b82f",
         intel: "f00cfc1e40030dc064f3220704f5661be07c128ca132ace32733b62b63a24b28"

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
