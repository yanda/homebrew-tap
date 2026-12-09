cask "soundorder" do
  version "1.1.1"
  sha256 "ca7b4845d63fd0c9d8423f09017481e1a1e59f8764f59221916bfb6bc7dbea47"

  url "https://github.com/yanda/soundorder-releases/releases/download/v#{version}/SoundOrder-#{version}.dmg"
  name "SoundOrder"
  desc "Prioritize audio input and output devices"
  homepage "https://github.com/yanda/soundorder-releases"

  livecheck do
    url "https://raw.githubusercontent.com/yanda/soundorder-releases/main/appcast.xml"
    strategy :sparkle
  end

  auto_updates true
  depends_on macos: ">= :tahoe"

  app "SoundOrder.app"

  zap trash: [
    "~/Library/Caches/com.yanda.SoundOrder",
    "~/Library/HTTPStorages/com.yanda.SoundOrder",
    "~/Library/Preferences/com.yanda.SoundOrder.plist",
  ]
end
