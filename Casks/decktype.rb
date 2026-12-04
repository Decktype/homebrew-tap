cask "decktype" do
  version "1.7.0"
  sha256 "63a19ea926ec886b4cdc6282b0583e45251f5a485dd48c56f6f52d33b406121c"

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
