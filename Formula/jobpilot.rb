# Homebrew formula for a tap: `brew install ashlesh-t/tap/jobpilot`.
# Thin wrapper — installs the PyPI package into an isolated virtualenv and links `jobpilot`.
# Put this in a tap repo named `homebrew-tap` (ashlesh-t/homebrew-tap) as Formula/jobpilot.rb.
class Jobpilot < Formula
  include Language::Python::Virtualenv

  desc "Automated job-hunt pipeline for Claude Code (scrape → score → tailor → notify)"
  homepage "https://github.com/ashlesh-t/jobpilot"
  url "https://files.pythonhosted.org/packages/source/j/jobpilot-ai/jobpilot_ai-2.0.0.tar.gz"
  sha256 "e738f53e5756986fe654b7773bb4379732dea4a60982cc07f2ef5b1e9a555096"
  license "MIT"

  depends_on "python@3.12"

  def install
    # Simple, maintainable install: create a venv and pip-install the package (+deps) into it.
    venv = virtualenv_create(libexec, "python3.12")
    system libexec/"bin/pip", "install", "jobpilot-ai[server]==#{version}"
    bin.install_symlink libexec/"bin/jobpilot"
  end

  test do
    assert_match "jobpilot", shell_output("#{bin}/jobpilot --version")
  end
end
