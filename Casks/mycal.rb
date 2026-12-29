cask "mycal" do
  version "1.1.0"
  sha256 "e47c54be84e771307dabfd6618f41f60386401d0836dc6b50a0cbd10bfd81667"

  url "https://github.com/ahmedelgabri/MyCal/releases/download/v1.1.0/MyCal-1.1.0-arm64.dmg"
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
