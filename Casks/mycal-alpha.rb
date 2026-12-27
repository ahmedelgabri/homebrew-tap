cask "mycal-alpha" do
  version "0.6.0-alpha.1"
  sha256 "1abef53d7e114e474df9abf877fd9a186de562b6427ba6a2326b19b669657441"

  url "https://github.com/ahmedelgabri/MyCal/releases/download/v0.6.0-alpha.1/MyCal-Alpha-0.6.0-alpha.1-arm64.dmg"
  name "MyCal Alpha"
  desc "Calendar for Google and iCloud accounts"
  homepage "https://github.com/ahmedelgabri/MyCal"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "MyCal Alpha.app"
  binary "#{appdir}/MyCal Alpha.app/Contents/Resources/bin/mycal-alpha"

  zap trash: [
    "~/Library/Application Support/com.ahmedelgabri.mycal-alpha",
    "~/Library/Caches/com.ahmedelgabri.mycal-alpha",
    "~/Library/Preferences/com.ahmedelgabri.mycal-alpha.plist",
    "~/Library/Saved Application State/com.ahmedelgabri.mycal-alpha.savedState",
  ]
end
