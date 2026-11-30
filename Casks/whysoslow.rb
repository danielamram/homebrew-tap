cask "whysoslow" do
  version "0.1.1"
  sha256 "8c949bcabf92952c043cfa6a874b9716ada753b5370e6e9ef9e56f58a2438876"

  url "https://github.com/danielamram/whysoslow/releases/download/v#{version}/WhySoSlow-#{version}.zip"
  name "WhySoSlow"
  desc "Menu bar app that explains in one sentence what is slowing the computer"
  homepage "https://github.com/danielamram/whysoslow"

  livecheck do
    url "https://github.com/danielamram/whysoslow/releases/latest/download/appcast.xml"
    strategy :sparkle
  end

  auto_updates true
  depends_on macos: :sonoma

  app "WhySoSlow.app"

  uninstall quit: "app.whysoslow.WhySoSlow"

  zap trash: [
    "~/Library/Caches/app.whysoslow.WhySoSlow",
    "~/Library/HTTPStorages/app.whysoslow.WhySoSlow",
    "~/Library/Preferences/app.whysoslow.WhySoSlow.plist",
  ]
end
