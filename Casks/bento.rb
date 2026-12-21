cask "bento" do
  version "0.5.0"
  sha256 "cc9592027727055a6f56df38f72268131b7ad4eec0860f0b68f0fc7cd4c3a27c"

  url "https://github.com/yanda/bento-releases/releases/download/v#{version}/Bento-#{version}.zip"
  name "Bento"
  desc "Organize menu bar icons into categories and display layouts"
  homepage "https://github.com/yanda/bento-releases"

  depends_on macos: :sequoia

  app "Bento.app"

  zap trash: "~/Library/Preferences/local.cleanbar.CleanBar.plist"
end
