class OpenbotSetup < Formula
  include Language::Python::Virtualenv

  desc "Declarative configuration management for OpenBot"
  homepage "https://github.com/korioinc/openbot-setup"
  url "https://github.com/korioinc/openbot-setup/archive/refs/tags/0.1.3.tar.gz"
  sha256 "67f06bb2f15fcf4fa5ceb33c4e822addee4c19ba2f96c00de638142c6a247bdd"

  depends_on "python@3.14"

  def install
    virtualenv_install_with_resources
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/openbot-setup --version")
  end
end
