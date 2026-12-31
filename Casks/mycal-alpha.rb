cask "mycal-alpha" do
  version "0.6.0-alpha.10"
  sha256 "3e0bbf484d2b021247ebf229caa3565080d64db5a8bec53a89bbfec51f32a52d"

  url "https://github.com/ahmedelgabri/MyCal/releases/download/v0.6.0-alpha.10/MyCal-Alpha-0.6.0-alpha.10-arm64.dmg"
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
