class GranolaSwitcher < Formula
  include Language::Python::Virtualenv

  desc "Fast account/profile switcher for the Granola macOS app"
  homepage "https://github.com/yanda/granola-switcher"
  url "https://github.com/yanda/granola-switcher/archive/refs/tags/v0.2.2.tar.gz"
  sha256 "f483c53323ea57c2f6e417974f80d3f6d70ac922bc27414832ff5e6fa48dae74"
  license "MIT"
  head "https://github.com/yanda/granola-switcher.git", branch: "main"

  deprecate! date: "2026-12-01", because: "Granola now supports multiple accounts natively"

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
