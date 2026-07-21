class GranolaSwitcher < Formula
  include Language::Python::Virtualenv

  desc "Fast account/profile switcher for the Granola macOS app"
  homepage "https://github.com/yanda/granola-switcher"
  url "https://github.com/yanda/granola-switcher/archive/refs/tags/v0.2.1.tar.gz"
  sha256 "ee108e094ae23b4ec188e75e56c36f80f77d5d45451ff08c8bf8a37cb0abd58f"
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
