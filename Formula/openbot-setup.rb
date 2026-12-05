class OpenbotSetup < Formula
  include Language::Python::Virtualenv

  desc "Declarative configuration management for OpenBot"
  homepage "https://github.com/korioinc/openbot-setup"
  url "https://github.com/korioinc/openbot-setup/archive/refs/tags/0.1.0.tar.gz"
  sha256 "33a9a5c16860e5b976ca80518f82bf82b1b204a757f2489eec5d571a7aaed7af"

  depends_on "python@3.14"

  def install
    virtualenv_install_with_resources
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/openbot-setup --version")
  end
end
