cask "mycal" do
  version "1.0.1"
  sha256 "67fe3e6a69bace1ea75613b7cc393eb594c507c0326eac3ec59bab31b4ebd112"

  url "https://github.com/ahmedelgabri/MyCal/releases/download/v1.0.1/MyCal-1.0.1-arm64.dmg"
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
