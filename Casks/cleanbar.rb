cask "cleanbar" do
  version "0.4.2"
  sha256 "0604425a90ccab73ad8e8fb6225ed7147039c8115f400faba20a61cd5cbe3530"

  url "https://github.com/yanda/cleanbar-releases/releases/download/v#{version}/CleanBar-#{version}.zip"
  name "CleanBar"
  desc "Organize menu bar icons into categories and display layouts"
  homepage "https://github.com/yanda/cleanbar-releases"

  depends_on macos: :sequoia

  app "CleanBar.app"

  zap trash: "~/Library/Preferences/local.cleanbar.CleanBar.plist"
end
