cask "mycal" do
  version "1.2.0"
  sha256 "a754c212588b976e4c872332ba4e5eb806c6db2fc53f9f48e045b646f5781ca2"

  url "https://github.com/ahmedelgabri/MyCal/releases/download/v1.2.0/MyCal-1.2.0-arm64.dmg"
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
