cask "mycal-alpha" do
  version "0.6.0-alpha.3"
  sha256 "69f194324a4b329b753e761a51159bbe36ffcaaf1cd9cf43923e6f82e527d1be"

  url "https://github.com/ahmedelgabri/MyCal/releases/download/v0.6.0-alpha.3/MyCal-Alpha-0.6.0-alpha.3-arm64.dmg"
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
