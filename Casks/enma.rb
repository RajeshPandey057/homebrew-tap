cask "enma" do
  version "0.1.1"
  sha256 "8b56292b7dec52c0cdadfca2f9f6e2ae91f6972ee64ef632fab7d33bab2a7421"

  url "https://github.com/RajeshPandey057/enma/releases/download/v#{version}/Enma.zip"
  name "Enma"
  desc "Keyboard-first clipboard manager"
  homepage "https://enma.rajeshpandey.dev/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Enma.app"

  uninstall quit: "dev.rajeshpandey.enma"

  zap trash: [
    "~/.config/enma",
    "~/Library/Application Support/Enma",
    "~/Library/Preferences/dev.rajeshpandey.enma.plist",
  ]
end
