cask "mycal" do
  version "2.0.0"
  sha256 "7b3cedda67adb105e41dcc522242d04906b2a6cf66e559e2d2e7017cb025305c"

  url "https://github.com/ahmedelgabri/MyCal/releases/download/v2.0.0/MyCal-2.0.0-arm64.dmg"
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
