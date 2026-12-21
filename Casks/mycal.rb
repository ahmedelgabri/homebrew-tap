cask "mycal" do
  version "0.4.2"
  sha256 "244429f244878edf4b7fe6370357e13b738a25d03ad2884c44e1ae8b5bd3b89b"

  url "https://github.com/ahmedelgabri/MyCal/releases/download/v0.4.2/MyCal-0.4.2-arm64.dmg"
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
