class Swe < Formula
  include Language::Python::Virtualenv

  desc "Manage AI coding CLIs, their sessions, usage and rate limits"
  homepage "https://github.com/starship-terminal/swe"
  url "https://github.com/starship-terminal/swe/releases/download/v1.2.4/swe-1.2.4-py3-none-any.whl",
      using: :nounzip
  sha256 "677bd0607bf53cd376794f936fde53d25e586bdd3922372ea45c815826eb14c2"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  depends_on "python@3.14"

  def install
    # The release wheel is pure Python with no dependencies, so it goes
    # straight into the virtualenv: no build backend, no resources.
    venv = virtualenv_create(libexec, "python3.14")
    venv.pip_install_and_link buildpath/"swe-#{version}-py3-none-any.whl"
  end

  test do
    assert_match "swe #{version}", shell_output("#{bin}/swe --version")
  end
end
