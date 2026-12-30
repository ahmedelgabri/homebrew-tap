cask "mycal" do
  version "1.1.1"
  sha256 "3ca8ee39ed52a8d70170c424e7336adb721aa43b4b773e73d94153a81a3888e1"

  url "https://github.com/ahmedelgabri/MyCal/releases/download/v1.1.1/MyCal-1.1.1-arm64.dmg"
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
