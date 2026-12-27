cask "mycal-alpha" do
  version "0.6.0-alpha.4"
  sha256 "80c0919fafcbc2053302be476fe8d7fd0b61b32c06514d9ea894887d2b8b9c03"

  url "https://github.com/ahmedelgabri/MyCal/releases/download/v0.6.0-alpha.4/MyCal-Alpha-0.6.0-alpha.4-arm64.dmg"
  name "MyCal Alpha"
  desc "Calendar for Google and iCloud accounts"
  homepage "https://github.com/ahmedelgabri/MyCal"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "MyCal Alpha.app"
  binary "#{appdir}/MyCal Alpha.app/Contents/Resources/bin/mycal-alpha"

  zap trash: [
    "~/Library/Application Support/com.ahmedelgabri.mycal-alpha",
    "~/Library/Caches/com.ahmedelgabri.mycal-alpha",
    "~/Library/Preferences/com.ahmedelgabri.mycal-alpha.plist",
    "~/Library/Saved Application State/com.ahmedelgabri.mycal-alpha.savedState",
  ]
end
