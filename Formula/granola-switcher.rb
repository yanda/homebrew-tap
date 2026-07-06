class GranolaSwitcher < Formula
  include Language::Python::Virtualenv

  desc "Fast account/profile switcher for the Granola macOS app"
  homepage "https://github.com/yanda/granola-switcher"
  url "https://github.com/yanda/granola-switcher/archive/refs/tags/v0.2.0.tar.gz"
  sha256 "b445ccbd75aa4e3a4939c1146fada44c4621d50a6ebb1d8a2c325184ff1b2ecf"
  license "MIT"
  head "https://github.com/yanda/granola-switcher.git", branch: "main"

  depends_on :macos
  depends_on "python@3.14"

  def install
    virtualenv_install_with_resources
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/granola-switcher --version")
    output = shell_output(
      "#{bin}/granola-switcher --live-dir #{testpath}/Granola --data-dir #{testpath}/data status",
    )
    assert_match "No captured profiles yet", output
  end
end
