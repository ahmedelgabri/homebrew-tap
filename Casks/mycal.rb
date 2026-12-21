cask "mycal" do
  version "0.4.1"
  sha256 "6a0f055b5ec54411bccfd916d2446c09973c531ae44a56cfe9674118c7ce40ab"

  url "https://github.com/ahmedelgabri/MyCal/releases/download/v0.4.1/MyCal-0.4.1-arm64.dmg"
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
