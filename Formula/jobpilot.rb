# Homebrew formula for a tap: `brew install ashlesh-t/tap/jobpilot`.
# Thin wrapper — installs the PyPI package into an isolated virtualenv and links `jobpilot`.
# Put this in a tap repo named `homebrew-tap` (ashlesh-t/homebrew-tap) as Formula/jobpilot.rb.
class Jobpilot < Formula
  include Language::Python::Virtualenv

  desc "Automated job-hunt pipeline for Claude Code (scrape → score → tailor → notify)"
  homepage "https://github.com/ashlesh-t/jobpilot"
  url "https://files.pythonhosted.org/packages/source/j/jobpilot-ai/jobpilot_ai-3.0.0.tar.gz"
  sha256 "3345081768b9cfb0d9a6b12ff3969d90943706972a18d5dc94d10bc6a0a3d1f3"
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
