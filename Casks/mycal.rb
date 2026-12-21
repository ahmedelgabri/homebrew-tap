cask "mycal" do
  version "0.5.0"
  sha256 "a80bbc3229ee179e6360f7ad43388f43f4884045b0c4ebd15cbaa10f89163c18"

  url "https://github.com/ahmedelgabri/MyCal/releases/download/v0.5.0/MyCal-0.5.0-arm64.dmg"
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
