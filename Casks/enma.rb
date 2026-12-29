cask "enma" do
  version "0.1.0"
  sha256 "0000000000000000000000000000000000000000000000000000000000000000"

  url "https://github.com/RajeshPandey057/enma/releases/download/v#{version}/Enma.zip",
      verified: "github.com/RajeshPandey057/enma/"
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
