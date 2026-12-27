cask "mycal-next" do
  version "0.6.0-next.4"
  sha256 "246bd07a8ad52e1b3f39cf8b67dc2fdbd0730d07b1c80d283ab3f4cd0d0fa669"

  url "https://github.com/ahmedelgabri/MyCal/releases/download/v0.6.0-next.4/MyCal-Next-0.6.0-next.4-arm64.dmg"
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
