cask "font-allo" do
  version "1.0"
  sha256 "bb60189d25dcc722d370cf51ea3aba64b9a9e3498f008fb665c4fb05d516ee73"

  url "https://github.com/joshpuckett/allo/releases/download/v#{version}/Allo-#{version}.zip"
  name "Allo"
  desc "Typeface for interfaces with variable weight, roundness, and optical size"
  homepage "https://allo.joshpuckett.me/"

  font "Allo-#{version}/fonts/otf/Allo-Black.otf"
  font "Allo-#{version}/fonts/otf/Allo-BlackOblique.otf"
  font "Allo-#{version}/fonts/otf/Allo-Bold.otf"
  font "Allo-#{version}/fonts/otf/Allo-BoldOblique.otf"
  font "Allo-#{version}/fonts/otf/Allo-ExtraBold.otf"
  font "Allo-#{version}/fonts/otf/Allo-ExtraBoldOblique.otf"
  font "Allo-#{version}/fonts/otf/Allo-ExtraLight.otf"
  font "Allo-#{version}/fonts/otf/Allo-ExtraLightOblique.otf"
  font "Allo-#{version}/fonts/otf/Allo-Light.otf"
  font "Allo-#{version}/fonts/otf/Allo-LightOblique.otf"
  font "Allo-#{version}/fonts/otf/Allo-Medium.otf"
  font "Allo-#{version}/fonts/otf/Allo-MediumOblique.otf"
  font "Allo-#{version}/fonts/otf/Allo-Oblique.otf"
  font "Allo-#{version}/fonts/otf/Allo-Regular.otf"
  font "Allo-#{version}/fonts/otf/Allo-SemiBold.otf"
  font "Allo-#{version}/fonts/otf/Allo-SemiBoldOblique.otf"
  font "Allo-#{version}/fonts/otf/Allo-Thin.otf"
  font "Allo-#{version}/fonts/otf/Allo-ThinOblique.otf"
  font "Allo-#{version}/fonts/variable/AlloVariable.ttf"

  zap :not_required
end
