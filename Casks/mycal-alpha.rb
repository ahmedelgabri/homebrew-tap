cask "mycal-alpha" do
  version "0.6.0-alpha.8"
  sha256 "3f5f403a929b9d77f03cdad9d2107c261fccd7438ec885b54924d16455c5ba73"

  url "https://github.com/ahmedelgabri/MyCal/releases/download/v0.6.0-alpha.8/MyCal-Alpha-0.6.0-alpha.8-arm64.dmg"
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
