cask "cozy" do
  arch arm: "arm64", intel: "x64"

  version "1.17.0"
  sha256 arm:   "7261db469fa9f9b7728bec29dd4a9bb3a8e4d20e671548d05161ea3ecc92aa1d",
         intel: "7c5cbcc32805ea434529e78b0df46ba3bd377c11b6ea7e4856442f30a7954a86"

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
