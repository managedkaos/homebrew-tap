class Browsers < Formula
  desc "Tools for working with web browsers on macOS"
  homepage "https://github.com/managedkaos/browser-tools"
  # The tap's update workflow rewrites the release tag in `url` and `sha256` on
  # each release (see the tap's scripts/update_formula.py). The asset name has no
  # version in it; Homebrew reads the version from the tag in the URL path.
  url "https://github.com/managedkaos/browser-tools/releases/download/v2026.11.19/browsers-macos-universal.tar.gz"
  sha256 "5536d019fc6d3b762a2a8c857fdc4e1fac6b4394f2e25710aec141ba8c6f47e3"
  license "MIT"

  depends_on macos: :sonoma

  def install
    bin.install "browsers"
    generate_completions_from_executable(bin/"browsers", "--generate-completion-script")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/browsers --version")
    assert_match "name", shell_output("#{bin}/browsers list --json")
  end
end
