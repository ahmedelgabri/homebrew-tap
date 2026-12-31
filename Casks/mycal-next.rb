cask "mycal-next" do
  version "0.6.0-next.12"
  sha256 "08560b58b9afa21bda01bfc311901dc01e6b9b7908a8dd76b5522d515e14be07"

  url "https://github.com/ahmedelgabri/MyCal/releases/download/v0.6.0-next.12/MyCal-Next-0.6.0-next.12-arm64.dmg"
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
