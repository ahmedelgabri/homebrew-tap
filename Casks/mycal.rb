cask "mycal" do
  version "0.4.4"
  sha256 "c59053fb7a2ca50954754a4ee90e405f0d15cd381abc83d77e17ea7fa16431e9"

  url "https://github.com/ahmedelgabri/MyCal/releases/download/v0.4.4/MyCal-0.4.4-arm64.dmg"
  name "MyCal"
  desc "Calendar for Google and iCloud accounts"
  homepage "https://github.com/ahmedelgabri/MyCal"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "MyCal.app"
  binary "#{appdir}/MyCal.app/Contents/Resources/bin/mycal"

  zap trash: [
    "~/Library/Application Support/MyCal",
    "~/Library/Preferences/com.ahmedelgabri.mycal.plist",
    "~/Library/Saved Application State/com.ahmedelgabri.mycal.savedState",
  ]
end
