cask "mycal" do
  version "0.4.0"
  sha256 "6341ddaedc6305b463ec91ffd9f6ba5f1783d0b383225f32e9ff42aaed232c86"

  url "https://github.com/ahmedelgabri/MyCal/releases/download/v0.4.0/MyCal-0.4.0-arm64.dmg"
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
