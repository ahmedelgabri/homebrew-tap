cask "mycal" do
  version "0.4.3"
  sha256 "c7ce6cbfb8c396b0e0e7603c593bedefc431ad840f894d92741cc61379e637f2"

  url "https://github.com/ahmedelgabri/MyCal/releases/download/v0.4.3/MyCal-0.4.3-arm64.dmg"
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
