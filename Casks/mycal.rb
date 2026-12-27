cask "mycal" do
  version "0.5.2"
  sha256 "5aa43ea195e0a6e0d90d549de9cd1e558816b89faecc12b4eb15f2a0e9577512"

  url "https://github.com/ahmedelgabri/MyCal/releases/download/v0.5.2/MyCal-0.5.2-arm64.dmg"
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
