cask "mycal" do
  version "0.4.5"
  sha256 "ca7835d3ca4ba365e162e6113dc79ab3e2bb3d6181953e8841f771ea3bad5059"

  url "https://github.com/ahmedelgabri/MyCal/releases/download/v0.4.5/MyCal-0.4.5-arm64.dmg"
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
