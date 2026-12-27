cask "mycal-next" do
  version "0.6.0-next.2"
  sha256 "a65008f804d2d2657ffea30c963ab4d79554e10fe0268d6547e25cf224f230c9"

  url "https://github.com/ahmedelgabri/MyCal/releases/download/v0.6.0-next.2/MyCal-Next-0.6.0-next.2-arm64.dmg"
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
