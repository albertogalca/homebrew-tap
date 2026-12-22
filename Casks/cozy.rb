cask "cozy" do
  arch arm: "arm64", intel: "x64"

  version "1.16.1"
  sha256 arm:   "bf22b5cc1d5ffff62f92a7343c5acdde85f8cc790e87a4d8fc4772d34dda4f3d",
         intel: "37c616223c675aca8526fd0cb4ee8aa2275e19c6c3f03e0d93241070dbaae48e"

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
