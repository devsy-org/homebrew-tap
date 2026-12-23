cask "devsy" do
  arch arm: "arm64", intel: "x64"

  version "1.30.2"
  sha256 arm:   "dda224c751196de262d438464a70aa6dca764cd66c09f631aed850df98cdc688",
         intel: "a20676a5d4456433d557be9ad2967d35eb3468e32edca7731ea9450961b4a62a"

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
