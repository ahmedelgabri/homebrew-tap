cask "mycal" do
  version "0.5.3"
  sha256 "ee4517fdaeaf3e2aab08f11332f6e6b7514ba3025fe9595ba36c8be57eadbfe7"

  url "https://github.com/ahmedelgabri/MyCal/releases/download/v0.5.3/MyCal-0.5.3-arm64.dmg"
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
