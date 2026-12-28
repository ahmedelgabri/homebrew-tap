cask "mycal-next" do
  version "0.6.0-next.8"
  sha256 "2ee7814df9bb6a5f95f9e9b2251ff6e4d62b74108b396cdf3ef7e4a06737a8bc"

  url "https://github.com/ahmedelgabri/MyCal/releases/download/v0.6.0-next.8/MyCal-Next-0.6.0-next.8-arm64.dmg"
  name "MyCal Next"
  desc "Calendar for Google and iCloud accounts"
  homepage "https://github.com/ahmedelgabri/MyCal"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "MyCal Next.app"
  binary "#{appdir}/MyCal Next.app/Contents/Resources/bin/mycal-next"

  zap trash: [
    "~/Library/Application Support/com.ahmedelgabri.mycal-next",
    "~/Library/Caches/com.ahmedelgabri.mycal-next",
    "~/Library/WebKit/com.ahmedelgabri.mycal-next",
    "~/Library/Preferences/com.ahmedelgabri.mycal-next.plist",
    "~/Library/Saved Application State/com.ahmedelgabri.mycal-next.savedState",
  ]
end
