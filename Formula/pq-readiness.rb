class PqReadiness < Formula
  include Language::Python::Virtualenv

  desc "Check domains and codebases for post-quantum cryptography readiness"
  homepage "https://github.com/FarukValjevac/pq-readiness"
  url "https://files.pythonhosted.org/packages/fa/ea/6eea3bf7b249279148a2a09ee5e8b5683f9901bc0f7d00a15491f87aab28/pq_readiness-1.16.0.tar.gz"
  sha256 "6171f713a4910a9bc674186f230ccee3d6fcc3555e5e36e9a22c92bb3e1c62a0"
  license "MIT"

  depends_on "cryptography"
  depends_on "libyaml"
  depends_on "python@3.15"

  resource "pyyaml" do
    url "https://files.pythonhosted.org/packages/e8/84/61687654a726c5a28b92f74c70745ee9bf769167e0222135399fe183abbe/pyyaml-6.0.5.tar.gz"
    sha256 "0a4ff1cc504d5eb9d6b29df2b701379809d9a98a6d30c09a0ae135feb9b3b5f4"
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
