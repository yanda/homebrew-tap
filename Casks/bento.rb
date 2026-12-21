cask "bento" do
  version "0.6.0"
  sha256 "48e148d214d33b71241a6bd0b45df4ecd8438618cdbde12fb202a2aec6125e57"

  url "https://github.com/yanda/bento-releases/releases/download/v#{version}/Bento-#{version}.zip"
  name "Bento"
  desc "Organize menu bar icons into categories and display layouts"
  homepage "https://github.com/yanda/bento-releases"

  depends_on macos: :sequoia

  app "Bento.app"

  zap trash: "~/Library/Preferences/com.yanda.Bento.plist"
end
