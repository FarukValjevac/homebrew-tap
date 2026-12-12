class PqReadiness < Formula
  include Language::Python::Virtualenv

  desc "Check domains and codebases for post-quantum cryptography readiness"
  homepage "https://github.com/FarukValjevac/pq-readiness"
  url "https://files.pythonhosted.org/packages/d2/38/1ffe61fa47482158c5d8aa4c52c0e6a2af5aee9b598ef2155cb9d8044d21/pq_readiness-1.10.3.tar.gz"
  sha256 "d91ae6f513b83661e5ac702bd6234b8cbff593e6d428711f021d2c7a8e670ca3"
  license "MIT"

  depends_on "cryptography"
  depends_on "libyaml"
  depends_on "python@3.15"

  resource "pyyaml" do
    url "https://files.pythonhosted.org/packages/76/b8/c0b780928e2fb1c87e9e375818c6f121da2398b071012d1747be300b83f4/pyyaml-6.0.4.tar.gz"
    sha256 "e24bf71af8a432d7808fabff134d38dfe16d3cbb41f2873bb4b1e42422de0a1a"
  end

  def install
    virtualenv_install_with_resources
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pq-readiness --version")
    (testpath/"app.py").write "key = RSA.generate()\n"
    output = shell_output("#{bin}/pq-readiness repo #{testpath} --out #{testpath}/reports", 1)
    assert_match "RSA", output
  end
end
