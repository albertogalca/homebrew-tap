cask "cozy" do
  arch arm: "arm64", intel: "x64"

  version "1.15.1"
  sha256 arm:   "7ffe9ca43127ccceeb637c18c6a729a0656569da19d81523d62b87e79dff3d9b",
         intel: "82ba08c8f1b5711e88d70d6f3e867e290fddeb83b71d0b5cadbea8645ae38dd4"

  url "https://cozyjournal.app/downloads/cozy-#{version}-#{arch}.dmg"
  name "Cozy"
  desc "Private journal that keeps entries as plain files on disk"
  homepage "https://cozyjournal.app/"

  livecheck do
    url "https://github.com/albertogalca/cozy-releases/releases/latest/download/latest-mac.yml"
    strategy :electron_builder
  end

  auto_updates true
  depends_on macos: :monterey

  app "Cozy.app"

  uninstall quit: "com.cantimplorastudio.cozy"

  zap trash: [
    "~/Library/Application Support/cozy",
    "~/Library/Caches/cozy-updater",
    "~/Library/HTTPStorages/com.cantimplorastudio.cozy",
    "~/Library/Logs/cozy",
    "~/Library/Preferences/com.cantimplorastudio.cozy.plist",
  ]
end
