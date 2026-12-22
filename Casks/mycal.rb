cask "mycal" do
  version "0.5.1"
  sha256 "08361939466c264267536e01b7b2af9fd0cab397dc05ccab114feafc00c18b48"

  url "https://github.com/ahmedelgabri/MyCal/releases/download/v0.5.1/MyCal-0.5.1-arm64.dmg"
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
