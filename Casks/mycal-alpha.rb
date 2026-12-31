cask "mycal-alpha" do
  version "0.6.0-alpha.9"
  sha256 "179029961458d3b51c2fc3d22b7ba2b029d67c06220a739711a33091bd478826"

  url "https://github.com/ahmedelgabri/MyCal/releases/download/v0.6.0-alpha.9/MyCal-Alpha-0.6.0-alpha.9-arm64.dmg"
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
