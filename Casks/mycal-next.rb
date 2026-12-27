cask "mycal-next" do
  version "0.6.0-next.3"
  sha256 "bf1812f7e7b5313e0ccb8ce6e41d83e1d3e4ce42957c1994a5f8aaa8852be6dc"

  url "https://github.com/ahmedelgabri/MyCal/releases/download/v0.6.0-next.3/MyCal-Next-0.6.0-next.3-arm64.dmg"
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
