cask "decktype" do
  version "1.6.0"
  sha256 "945b2d0ee876c2be97285d9c4b76ecf67154049de3994663fa9226dc0a241d86"

  url "https://releases.decktype.com/Decktype_#{version}_aarch64.dmg"
  name "Decktype"
  desc "AI-native presentation editor"
  homepage "https://decktype.com/"

  livecheck do
    url "https://releases.decktype.com/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on :macos

  app "Decktype.app"

  zap trash: [
    "~/Library/Application Support/Decktype",
    "~/Library/Caches/com.decktype.app",
    "~/Library/Caches/com.decktype.app.sparkle",
    "~/Library/Preferences/com.decktype.app.plist",
  ]
end
