cask "mycal" do
  version "1.0.0"
  sha256 "7d56fe9dcd0cf9a521a79e49404b08954b6fb11bc0790486a5645541454bac7c"

  url "https://github.com/ahmedelgabri/MyCal/releases/download/v1.0.0/MyCal-1.0.0-arm64.dmg"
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
