cask "cozy" do
  arch arm: "arm64", intel: "x64"

  version "1.12.0"
  sha256 arm:   "679f8d5a7a10430a6df40442ff897fb2b642e66afb3a4302ce5321f827e95465",
         intel: "ecb627e53a2fabf7066eeb9e1f5c24df2ea15983c981631c8a82c9c3e2d6cf3a"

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
