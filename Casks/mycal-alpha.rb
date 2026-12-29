cask "mycal-alpha" do
  version "0.6.0-alpha.7"
  sha256 "4a6a8d522d7c8cd1be9a14fa34e156e67ab0dcf3e8e21bf914e961f6b62dcaaf"

  url "https://github.com/ahmedelgabri/MyCal/releases/download/v0.6.0-alpha.7/MyCal-Alpha-0.6.0-alpha.7-arm64.dmg"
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
