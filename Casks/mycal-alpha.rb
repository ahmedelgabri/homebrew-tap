cask "mycal-alpha" do
  version "0.6.0-alpha.2"
  sha256 "0a085faf8d708324cd6a805c48b917739f897b7410d5d936fc5360777a0e96d0"

  url "https://github.com/ahmedelgabri/MyCal/releases/download/v0.6.0-alpha.2/MyCal-Alpha-0.6.0-alpha.2-arm64.dmg"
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
