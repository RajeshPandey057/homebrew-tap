cask "enma" do
  version "0.1.2"
  sha256 "b9ba733939df1f9b45bce4df745cd45977dc7fe4ecf3367b74e3c7ffb3516481"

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
