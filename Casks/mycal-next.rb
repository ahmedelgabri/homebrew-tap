cask "mycal-next" do
  version "0.6.0-next.9"
  sha256 "1d4c4e90ee53319ab20beaf1ec9326f7b7e6d3f74f8378ce8002b7b72994142f"

  url "https://github.com/ahmedelgabri/MyCal/releases/download/v0.6.0-next.9/MyCal-Next-0.6.0-next.9-arm64.dmg"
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
