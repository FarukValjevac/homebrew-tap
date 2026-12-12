class PqReadiness < Formula
  include Language::Python::Virtualenv

  desc "Check domains and codebases for post-quantum cryptography readiness"
  homepage "https://github.com/FarukValjevac/pq-readiness"
  url "https://files.pythonhosted.org/packages/56/b0/eab9d4569b541e45a9d74aa1a537a78ed9cf23527f45f8bc78db40e6bf56/pq_readiness-1.10.0.tar.gz"
  sha256 "016533bdf1b4ba66c2cfdbefd314bd5df7a44d7d8093dd5705fc7e520df7532c"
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
