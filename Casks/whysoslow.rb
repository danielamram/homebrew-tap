cask "whysoslow" do
  version "0.1.0"
  sha256 "119d2d56d3649387dd2c2f6a66acc18a41a1b0e744af0814320343bfab9c042f"

  url "https://github.com/danielamram/whysoslow/releases/download/v#{version}/WhySoSlow-#{version}.zip"
  name "WhySoSlow"
  desc "Menu bar app that explains in one sentence what is slowing the computer"
  homepage "https://github.com/danielamram/whysoslow"

  livecheck do
    url "https://github.com/danielamram/whysoslow/releases/latest/download/appcast.xml"
    strategy :sparkle
  end

  auto_updates true
  depends_on macos: ">= :sonoma"

  app "WhySoSlow.app"

  uninstall quit: "app.whysoslow.WhySoSlow"

  zap trash: [
    "~/Library/Caches/app.whysoslow.WhySoSlow",
    "~/Library/HTTPStorages/app.whysoslow.WhySoSlow",
    "~/Library/Preferences/app.whysoslow.WhySoSlow.plist",
  ]
end
