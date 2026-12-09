cask "switchyard" do
  version "0.5.0"
  sha256 "a9510430d230e822ea55b48a594f770c5453f7c07f436e6da53cfab1efda280e"

  url "https://yanda.github.io/switchyard-releases/Switchyard-#{version}.zip",
      verified: "yanda.github.io/switchyard-releases/"
  name "Switchyard"
  desc "Route links to the appropriate Google Chrome profile"
  homepage "https://github.com/yanda/switchyard-releases"

  livecheck do
    url "https://yanda.github.io/switchyard-releases/appcast.xml"
    strategy :sparkle do |item|
      item.short_version
    end
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

  app "Switchyard.app"

  zap trash: [
    "~/Library/Caches/com.yanda.Switchyard",
    "~/Library/HTTPStorages/com.yanda.Switchyard",
    "~/Library/Preferences/com.yanda.Switchyard.plist",
  ]
end
