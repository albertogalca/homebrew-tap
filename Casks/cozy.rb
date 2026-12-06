cask "cozy" do
  arch arm: "arm64", intel: "x64"

  version "1.14.0"
  sha256 arm:   "9c08ac238b04a3e6b72b94dc1b25238f5be0a2fc1b8db0da5ec0be40dd87d4a6",
         intel: "fcfa1ed35044a092855f7ceac82f09a667879abd1428c3cd28bcb83fe7b9408d"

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
