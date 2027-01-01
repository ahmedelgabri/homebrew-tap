cask "mycal" do
  version "2.1.0"
  sha256 "791a52793f63f7d78c27c9c9210b2637eca85c0f82238377b9be88a0a67771cf"

  url "https://github.com/ahmedelgabri/MyCal/releases/download/v2.1.0/MyCal-2.1.0-arm64.dmg"
  name "MyCal"
  desc "Calendar for Google and iCloud accounts"
  homepage "https://github.com/ahmedelgabri/MyCal"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "MyCal.app"
  binary "#{appdir}/MyCal.app/Contents/Resources/bin/mycal"

  zap trash: [
    "~/Library/Application Support/MyCal",
    "~/Library/Preferences/com.ahmedelgabri.mycal.plist",
    "~/Library/Saved Application State/com.ahmedelgabri.mycal.savedState",
  ]
end
