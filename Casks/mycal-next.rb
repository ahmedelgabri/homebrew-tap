cask "mycal-next" do
  version "0.6.0-next.11"
  sha256 "8a89d033013d5773eb21c8d0cdbc47d4a9d57102b6eb2edf1be1feed041f1133"

  url "https://github.com/ahmedelgabri/MyCal/releases/download/v0.6.0-next.11/MyCal-Next-0.6.0-next.11-arm64.dmg"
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
