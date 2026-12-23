class Terllm < Formula
  include Language::Python::Virtualenv

  desc "Coding agent that runs on free LLM tiers and switches models when one runs out"
  homepage "https://github.com/FarukValjevac/TerLLM"
  url "https://files.pythonhosted.org/packages/4d/4c/561a9b0e0ae5918524e84cc3abea98141fda44eb53edb07ee95b73dce8b1/terllm-0.6.2.tar.gz"
  sha256 "c7e216929f0dae288ae3fb6bff0798369b60bec5244e35bfa3009d176ce9bb49"
  license "MIT"

  bottle do
    root_url "https://github.com/FarukValjevac/TerLLM/releases/download/v0.6.2"
    sha256 cellar: :any, arm64_sequoia: "0eca00fde64f613d73832ce5084213cf887572ad307b5260562b8bcccca12090"
    sha256 cellar: :any, x86_64_linux:  "2b0b51a766692fe166b01fac6d2e22a0c795fc5eda0bb63a8f35eada54a1f7c3"
  end

  depends_on "pkgconf" => :build
  depends_on "rust" => :build
  depends_on "openssl@3"
  depends_on "python@3.13"

  uses_from_macos "libffi"

  pypi_packages exclude_packages: %w[sqlite-vec]

  resource "aiosqlite" do
    url "https://files.pythonhosted.org/packages/4e/8a/64761f4005f17809769d23e518d915db74e6310474e733e3593cfc854ef1/aiosqlite-0.22.1.tar.gz"
    sha256 "043e0bd78d32888c0a9ca90fc788b38796843360c855a7262a532813133a0650"
  end

  resource "annotated-doc" do
    url "https://files.pythonhosted.org/packages/0b/7d/bdbf3062e5dae31da8b3de1e3269110beb93d268df4a7f6d22b167c6cee0/annotated_doc-0.0.7.tar.gz"
    sha256 "0a30ef8f5322a4173720ae6712dc9a5e58f5a19868f3f167b4b5778db066c2b5"
  end

  resource "annotated-types" do
    url "https://files.pythonhosted.org/packages/5f/56/a8120250d128bed162cd73c76d45f6ef9991f3e068f62a8ee060afa3104a/annotated_types-0.8.0.tar.gz"
    sha256 "13b2beaad985e05e2d6407ee4c4f35590b11f8d693a258a561055cac8f64cab7"
  end

  resource "anyio" do
    url "https://files.pythonhosted.org/packages/a1/98/7e457a3b014976887a050561955c0b76e1e7e2d6e27b78ecef2ef80518f2/anyio-4.16.0.tar.gz"
    sha256 "59bb03251907983d1603d27c3087ddb1e93299ea2163adcdba37899a4fb12ffb"
  end

  resource "certifi" do
    url "https://files.pythonhosted.org/packages/51/33/4cd27639502f010084bcef7a2036391dd637439901341ce1a530f36f6e51/certifi-2026.11.20.tar.gz"
    sha256 "af1cb240a8133f105aa52684a3a3258339d7f2fd0bd4e2812698ff5cf5588c4e"
  end

  resource "cffi" do
    url "https://files.pythonhosted.org/packages/9e/ef/008a1939e372c06329a3fce4279c02f328488f3526744906eeec3da7ad5f/cffi-2.1.1.tar.gz"
    sha256 "dd31f52ea1086513bb9df30f8fcee9b8918323ae067a3d5b78bc826a000712be"
  end

  resource "charset-normalizer" do
    url "https://files.pythonhosted.org/packages/c2/c3/cae6d3bdefd96a941ffc247c714ac4babc488a69012e11c058f6c17c6c47/charset_normalizer-3.5.3.tar.gz"
    sha256 "a250888753faa289e2997962fbb17c4960cbdb58575533ca6fceee68c224bdff"
  end

  resource "cryptography" do
    url "https://files.pythonhosted.org/packages/e5/a7/3c9b78fd33e9c264b88fb9233dba784eb3516c892386b404f93e4cb5c68b/cryptography-51.0.1.tar.gz"
    sha256 "1f763c5bcb70bd3edcf94ba085ea576de3e1f8ca77703b7c06838a67762d7483"
  end

  resource "distro" do
    url "https://files.pythonhosted.org/packages/fc/f8/98eea607f65de6527f8a2e8885fc8015d3e6f5775df186e443e0964a11c3/distro-1.9.0.tar.gz"
    sha256 "2fa77c6fd8940f116ee1d6b94a2f90b13b5ea8d019b98bc8bafdcabcdd9bdbed"
  end

  resource "filelock" do
    url "https://files.pythonhosted.org/packages/fd/31/6a97257d2f6c287adae314ac5cdaf20fd89d700497daacbb16b9fa415b73/filelock-4.7.0.tar.gz"
    sha256 "e8bd243a446fc6d5b72beaf66ea9c8fe861b9c9282cd22866c41e9899182c076"
  end

  resource "h11" do
    url "https://files.pythonhosted.org/packages/01/ee/02a2c011bdab74c6fb3c75474d40b3052059d95df7e73351460c8588d963/h11-0.16.0.tar.gz"
    sha256 "4e35b956cf45792e4caa5885e69fba00bdbc6ffafbfa020300e549b208ee5ff1"
  end

  resource "httpcore" do
    url "https://files.pythonhosted.org/packages/06/94/82699a10bca87a5556c9c59b5963f2d039dbd239f25bc2a63907a05a14cb/httpcore-1.0.9.tar.gz"
    sha256 "6e34463af53fd2ab5d807f399a9b45ea31c3dfa2276f15a2c3f00afff6e176e8"
  end

  resource "httpcore2" do
    url "https://files.pythonhosted.org/packages/5b/0a/1876043c01e3b70e99f7191e7ee27d7814ce78c53bbd45192fe49b4b1f1d/httpcore2-2.18.1.tar.gz"
    sha256 "102fedc5041ea203b7776445c5a3a41566d8225b030a4bb33cd9c7486645cd5e"
  end

  resource "httpx" do
    url "https://files.pythonhosted.org/packages/9a/d5/b4d2c4d397b7c0222635cd069098f232fb5cba31f6749e77b339e263b52c/httpx-0.29.0.tar.gz"
    sha256 "700928ee6c1f4213795e67c47eba8f8553639069fea89199f71d654e38edc593"
  end

  resource "httpx2" do
    url "https://files.pythonhosted.org/packages/07/34/15ac43ec1628a2528169ae86189ebdfa59bf7987e75fe3060a858f3c0902/httpx2-2.18.1.tar.gz"
    sha256 "f88c9d269efd0b6ee4a8e646a58d2729e91deca8573c99b735de5c9623cb58d6"
  end

  resource "idna" do
    url "https://files.pythonhosted.org/packages/f4/93/83426e4c44739bb1a111a50d9bbb4a6153da9626b0a662a5abf646d95a02/idna-3.22.tar.gz"
    sha256 "136575f565152762663bf6bd8c7f11b78fc2e31c9b7bc2305c5a7bc61b7788ed"
  end

  resource "jaraco-classes" do
    url "https://files.pythonhosted.org/packages/06/c0/ed4a27bc5571b99e3cff68f8a9fa5b56ff7df1c2251cc715a652ddd26402/jaraco.classes-3.4.0.tar.gz"
    sha256 "47a024b51d0239c0dd8c8540c6c7f484be3b8fcf0b2d85c13825780d3b3f3acd"
  end

  resource "jaraco-context" do
    url "https://files.pythonhosted.org/packages/af/50/4763cd07e722bb6285316d390a164bc7e479db9d90daa769f22578f698b4/jaraco_context-6.1.2.tar.gz"
    sha256 "f1a6c9d391e661cc5b8d39861ff077a7dc24dc23833ccee564b234b81c82dfe3"
  end

  resource "jaraco-functools" do
    url "https://files.pythonhosted.org/packages/6c/1f/c23395957d41ccf27c4e535c3d334c4051e5395b3752057ba4cbaec35c56/jaraco_functools-4.6.0.tar.gz"
    sha256 "880c577ec9720b3a052d5bc611fb9f2269b3d87902ef42440df443b88e443280"
  end

  resource "jeepney" do
    url "https://files.pythonhosted.org/packages/7b/6f/357efd7602486741aa73ffc0617fb310a29b588ed0fd69c2399acbb85b0c/jeepney-0.9.0.tar.gz"
    sha256 "cf0e9e845622b81e4a28df94c40345400256ec608d0e55bb8a3feaa9163f5732"
  end

  resource "jiter" do
    url "https://files.pythonhosted.org/packages/9a/20/8c1f26cf52b727ffa85be9d914f43ddc99c9480a92730590e558968ce637/jiter-0.21.0.tar.gz"
    sha256 "7c16b3907517644790b72a5c1616096caf355a018ef4431273b15493ce0b1eb8"
  end

  resource "jsonpatch" do
    url "https://files.pythonhosted.org/packages/39/ae/1d5af7d1a2ba1a9be989cada1bcf7789f5ddb7689899861c57518964e474/jsonpatch-1.49.tar.gz"
    sha256 "6cda5c2a85f8be92056a05122e57aedfe5e7580ff9e0c62624071cd5f45465cb"
  end

  resource "jsonpointer" do
    url "https://files.pythonhosted.org/packages/46/cb/2c3112a061a718d93866c2555dad1e9d53865e4703d0f3be550d252b277b/jsonpointer-3.12.tar.gz"
    sha256 "7a3dcc11b64053eaa9c549e85e413f8d40a075215f793a331bed9182a14251ae"
  end

  resource "keyring" do
    url "https://files.pythonhosted.org/packages/43/4b/674af6ef2f97d56f0ab5153bf0bfa28ccb6c3ed4d1babf4305449668807b/keyring-25.7.0.tar.gz"
    sha256 "fe01bd85eb3f8fb3dd0405defdeac9a5b4f6f0439edbb3149577f244a2e8245b"
  end

  resource "langchain" do
    url "https://files.pythonhosted.org/packages/97/c7/45904e7289783b3c4b25e8115b1ef6df8d52c6fd46f65c1a81ced609cec8/langchain-1.7.1.tar.gz"
    sha256 "764a3f4827b328217d213df3f3e984bc3af2ea74644a3a9bcffecf6329931cd1"
  end

  resource "langchain-core" do
    url "https://files.pythonhosted.org/packages/bb/10/89255e189bf69f923d73f2c3a31755282c2f564359f08c11555a2b7080cf/langchain_core-1.9.6.tar.gz"
    sha256 "da9ae579615a3b4fc03f98d8df7be08d5889efad06a08eb9fc96ab2020fb62ec"
  end

  resource "langchain-openai" do
    url "https://files.pythonhosted.org/packages/e9/a4/581fb33674b0e428911823cdb17681d0d439b918dc45a4556ef0752aa187/langchain_openai-1.8.11.tar.gz"
    sha256 "5d7c6f546685d3c6226d0fee2ed1ee979b9c3562ede93f24d691aa69392e2a9d"
  end

  resource "langchain-protocol" do
    url "https://files.pythonhosted.org/packages/a2/5c/94ffa0c0b9445ac284bf7c0aebf2fa3a32bdf27c20aaf2f061746375b670/langchain_protocol-0.0.22.tar.gz"
    sha256 "61267bc9f478c9df35ccdafd9fdf556b2698435232d59def54b3809bb02585bb"
  end

  resource "langgraph" do
    url "https://files.pythonhosted.org/packages/f3/9e/666b7cb15c08ed3772041ac6f101cd9af162061aa90329866290033bac59/langgraph-1.3.5.tar.gz"
    sha256 "13bd5c5a47b3a16b0b5b7eb8d760517f16033bd2d8af1a04377b0a0c03651636"
  end

  resource "langgraph-checkpoint" do
    url "https://files.pythonhosted.org/packages/bf/3f/a4491cf60b7ef241a34f345de5f37f9c3b7057e2fdc6a1e2a7b561fb4efd/langgraph_checkpoint-4.4.1.tar.gz"
    sha256 "87a9431529b9d4ff65f5bbbf95bed9174a44ff392175931a263d584eda1af482"
  end

  resource "langgraph-checkpoint-sqlite" do
    url "https://files.pythonhosted.org/packages/5a/ab/0832a68b4c5ca0cb2546bbb75037725abbf54c95070f1fe66f923d3cd2fe/langgraph_checkpoint_sqlite-3.2.0.tar.gz"
    sha256 "bd72610e87ffd2249a38f2ffc5f3ce9e457ce46cf5a020f96fbac96daffb0422"
  end

  resource "langgraph-prebuilt" do
    url "https://files.pythonhosted.org/packages/33/27/92246f07cd718d2ab05f1b0bd618d47a20efd63b854690c04b4b175597c3/langgraph_prebuilt-1.2.0.tar.gz"
    sha256 "be81b0cc2784ab3d67be52e3c1d63bcaceaff96d8545f67891b80ed4e90cf601"
  end

  resource "langgraph-sdk" do
    url "https://files.pythonhosted.org/packages/de/c9/a42b8875312dc2a694aea5a774f79d0f06b4d5753b2392dc72e4070233d3/langgraph_sdk-0.4.17.tar.gz"
    sha256 "aab5b3e41c06c98f3d5e226506f7acb8605e88386c1c5289e57c51e5d425d4fa"
  end

  resource "langsmith" do
    url "https://files.pythonhosted.org/packages/9e/48/22ee1172eeb9002a9071fe3e3c3caaf21cfa7ebf92abee809eb3baa5529e/langsmith-0.18.2.tar.gz"
    sha256 "ecc1bf3518153a445e76380699470c3b8a3c60a7e9908e72d638403b02ed7dfd"
  end

  resource "markdown-it-py" do
    url "https://files.pythonhosted.org/packages/d6/42/7307c420a8571c10f5a10ecc9f5cccbb433093f4ba69e03f32efb09e05e6/markdown_it_py-4.4.0.tar.gz"
    sha256 "fd3818d620986c906b06e15cd8d2013a55fe58c948ce1fe6f2ebf926145a0503"
  end

  resource "mdurl" do
    url "https://files.pythonhosted.org/packages/d6/54/cfe61301667036ec958cb99bd3efefba235e65cdeb9c84d24a8293ba1d90/mdurl-0.1.2.tar.gz"
    sha256 "bb413d29f5eea38f31dd4754dd7377d4465116fb207585f97bf925588687c1ba"
  end

  resource "meteorjson" do
    url "https://files.pythonhosted.org/packages/6b/5f/a1672c32245cba237bbd77c2fafbb07ca50fd5330c1268c694259ddbc947/meteorjson-3.13.0.tar.gz"
    sha256 "0e88f4df859e88580cda521e9c84a22260f35cddd94fe9be91b2938e6ba35cdd"
  end

  resource "more-itertools" do
    url "https://files.pythonhosted.org/packages/52/b8/c63995bebbb9ac9c059350e0fb8c82c2420c85aeca7d34e40aecf3df9281/more_itertools-11.2.1.tar.gz"
    sha256 "cbf08fd0af284dc69718b9b76a8e6203df624d70209ea511e4219d350c856f63"
  end

  resource "openai" do
    url "https://files.pythonhosted.org/packages/a8/82/f4d18754e319b8624270c2203045458900114e8f5c552339c3bb86ed9b88/openai-3.74.1.tar.gz"
    sha256 "d929e767ec9f855e329778ec1d2b10e6620808d7abe2665a70612ce3c33f63ba"
  end

  resource "ormsgpack" do
    url "https://files.pythonhosted.org/packages/aa/cf/6fc4c892122f46d0660fa99e9a07514511bb6b33865e1629af88d7534ed9/ormsgpack-1.13.1.tar.gz"
    sha256 "803143ae0ab68e55baa14967595332e5c372b7f27f1ddf1b5b115329b17ccc41"
  end

  resource "packaging" do
    url "https://files.pythonhosted.org/packages/c3/75/ffb1dc0ed12352139fb4ca0e3fde4325a23e3d0f3f40efe89717bc4f557b/packaging-26.4.tar.gz"
    sha256 "c4b671c41ddb9bf26e543c37723610d28fb6bf7affc4da17cf048d419d2c062a"
  end

  resource "platformdirs" do
    url "https://files.pythonhosted.org/packages/b8/8d/c3b0840a40572d99481fdec63432d5c628be59b9757f1c94252c6196a8b6/platformdirs-4.16.0.tar.gz"
    sha256 "95b650a05a7ff99a7b1dc618e19ae3fd4711431d0bd42fef3ece7d4014b6a2ef"
  end

  resource "prompt-toolkit" do
    url "https://files.pythonhosted.org/packages/7d/ea/39b988c938f75cb75d7045b5c69f8bfed47ee2152c8837fb403de29d6fb8/prompt_toolkit-3.0.53.tar.gz"
    sha256 "9ec8a0ad96d5c56148b3f914aa79c1564c3fde5d2e6b876e7bc327e353cf8fa6"
  end

  resource "pycparser" do
    url "https://files.pythonhosted.org/packages/cb/27/eeb9f307bf07060f3d9f9aa0fb8c15b01bdfded0a941e4b2719c7f94cacd/pycparser-3.12.tar.gz"
    sha256 "f03387877eab82ce01bbdfd0ba7252ee55a90b1c708d5129e2ce915475cf1db6"
  end

  resource "pydantic" do
    url "https://files.pythonhosted.org/packages/8e/25/3ec212432a6031b65f043eaca9c820ddf87c0d0aa330023e64f79fcb5db6/pydantic-2.14.4.tar.gz"
    sha256 "7c19f1d46f8accf55a4617a6116e1ade64840870f397b846a2c53fb9019414ba"
  end

  resource "pydantic-core" do
    url "https://files.pythonhosted.org/packages/fb/63/0ceb815a7762576027ce388544c573d440574f95afb1302a2496b96db548/pydantic_core-2.50.5.tar.gz"
    sha256 "1e740886083ff95530d694e6a3f09ed914bcf92a496d16acd307c6c3484fc36d"
  end

  resource "pygments" do
    url "https://files.pythonhosted.org/packages/49/2e/ced460408999b33da6b31b0021b0f37d329e202d4169aeb164493778f25b/pygments-2.21.0.tar.gz"
    sha256 "610ca751c9bc2492b38eb9a38a7fbc93edbbb2d7182edaf34e66ae493dee5c8c"
  end

  resource "pyyaml" do
    url "https://files.pythonhosted.org/packages/e8/84/61687654a726c5a28b92f74c70745ee9bf769167e0222135399fe183abbe/pyyaml-6.0.5.tar.gz"
    sha256 "0a4ff1cc504d5eb9d6b29df2b701379809d9a98a6d30c09a0ae135feb9b3b5f4"
  end

  resource "regex" do
    url "https://files.pythonhosted.org/packages/d9/ba/c90ca0c8ab62bd547a9d200c2402c19147c2247f5deb4e21701474398be0/regex-2026.12.19.tar.gz"
    sha256 "a37cc60c211acc3964e62acea22188636f90c6d4a017e0b1adf171219f7ae724"
  end

  resource "requests" do
    url "https://files.pythonhosted.org/packages/ac/c3/e2a2b89f2d3e2179abd6d00ebd70bff6273f37fb3e0cc209f48b39d00cbf/requests-2.34.2.tar.gz"
    sha256 "f288924cae4e29463698d6d60bc6a4da69c89185ad1e0bcc4104f584e960b9ed"
  end

  resource "requests-toolbelt" do
    url "https://files.pythonhosted.org/packages/f3/61/d7545dafb7ac2230c70d38d31cbfe4cc64f7144dc41f6e4e4b78ecd9f5bb/requests-toolbelt-1.0.0.tar.gz"
    sha256 "7681a0a3d047012b5bdc0ee37d7f8f07ebe76ab08caeccfc3921ce23c88d5bc6"
  end

  resource "rich" do
    url "https://files.pythonhosted.org/packages/c0/8f/0722ca900cc807c13a6a0c696dacf35430f72e0ec571c4275d2371fca3e9/rich-15.0.0.tar.gz"
    sha256 "edd07a4824c6b40189fb7ac9bc4c52536e9780fbbfbddf6f1e2502c31b068c36"
  end

  resource "secretstorage" do
    url "https://files.pythonhosted.org/packages/1c/03/e834bcd866f2f8a49a85eaff47340affa3bfa391ee9912a952a1faa68c7b/secretstorage-3.5.0.tar.gz"
    sha256 "f04b8e4689cbce351744d5537bf6b1329c6fc68f91fa666f60a380edddcd11be"
  end

  resource "shellingham" do
    url "https://files.pythonhosted.org/packages/58/15/8b3609fd3830ef7b27b655beb4b4e9c62313a4e8da8c676e142cc210d58e/shellingham-1.5.4.tar.gz"
    sha256 "8dbca0739d487e5bd35ab3ca4b36e11c4078f3a234bfce294b0a0291363404de"
  end

  resource "sniffio" do
    url "https://files.pythonhosted.org/packages/a2/87/a6771e1546d97e7e041b6ae58d80074f81b7d5121207425c964ddf5cfdbd/sniffio-1.3.1.tar.gz"
    sha256 "f4324edc670a0f49750a81b895f35c3adb843cca46f0530f79fc1babb23789dc"
  end

  resource "tenacity" do
    url "https://files.pythonhosted.org/packages/82/9e/497c1c8ebe5a5b5d1d4a7511aea22c0bb1a97e3170d98abdef0e1b34265a/tenacity-9.2.1.tar.gz"
    sha256 "a606b5c808d0cded4a359d5b9932d867ff2a6a6b64d37350260fd01bbdf83839"
  end

  resource "tiktoken" do
    url "https://files.pythonhosted.org/packages/66/62/167a842aa0429d45f5e797354fd4343a96f6043d67d0513c675c7b8d36e6/tiktoken-0.14.0.tar.gz"
    sha256 "231dec90efcdccf1b565a1416107736f1e09b1a08fe736ef9d6363e626d03874"
  end

  resource "truststore" do
    url "https://files.pythonhosted.org/packages/ee/9f/c5201d42a484c061e528825fc8e2d565f5abd50a4ced6fb7d29c4ec99b2b/truststore-0.10.5.tar.gz"
    sha256 "30d36967ccaded5cbb38d602c433f53600036c79d502f4533a49b60a03bbefcd"
  end

  resource "typer" do
    url "https://files.pythonhosted.org/packages/a8/84/3551659d0d3d54c329b8ac35754c17e4e1270f59910c2c1e5a13f7366d29/typer-0.29.5.tar.gz"
    sha256 "10a9806f2b03a5579ab2ebce39c5daba9c268b61b1a3e485db040ea0e1342e68"
  end

  resource "typing-extensions" do
    url "https://files.pythonhosted.org/packages/f6/cc/6253133b5bb138fc3306cebfbda2c520f545d36b5be2c7255cc528bb45d6/typing_extensions-4.16.0.tar.gz"
    sha256 "dc983d19a509c94dba722ee6abd33940f7c05a89e243c47e907eb4db6f1a43e5"
  end

  resource "typing-inspection" do
    url "https://files.pythonhosted.org/packages/ff/50/0195198eb1d75bab716bb0a813abea4cc394bfa17a92a189f021a34859af/typing_inspection-0.4.5.tar.gz"
    sha256 "7f16c411e7930dc79596d42ab44672a3fe5f60eb34b781a1647e7872363120c7"
  end

  resource "urllib3" do
    url "https://files.pythonhosted.org/packages/d4/a4/bbf89623456fed491a6620fb1983795ae40d3bdd29baa3816895f4047240/urllib3-2.8.1.tar.gz"
    sha256 "e7d3300530d62cdca7358781619e2d9ec169098e948ec0a2c5bef45b652f6b95"
  end

  resource "uuid-utils" do
    url "https://files.pythonhosted.org/packages/52/f5/3ed2797f0ecbb663d7ea1e4094c1b0de073c52fb7d68c99c8fd96d61cb5e/uuid_utils-1.3.0.tar.gz"
    sha256 "1c190a164ffaddfeb3ed5c2b01903b57330dd8857be7a63e05eda4e7c10c66b2"
  end

  resource "wcwidth" do
    url "https://files.pythonhosted.org/packages/26/a7/47de4acf6d05145685a9c8ac9de666af935a1cf491197e8add76d4c4f21d/wcwidth-0.9.6.tar.gz"
    sha256 "17ed780897b9dcc95eb71324425b2bc0500a6f4d4f2461db6ac4fd212daa3f3c"
  end

  resource "websockets" do
    url "https://files.pythonhosted.org/packages/75/79/590c5f0cc7d1661195aeefccb0e342b79f4c77d368d526d028821a390332/websockets-17.4.tar.gz"
    sha256 "09d3939b70df0c8ad2da145ebd50978bccaee1d565e838b0e7921a34d38571eb"
  end

  resource "xxhash" do
    url "https://files.pythonhosted.org/packages/c9/b5/3d11d3830ace56d67ea83136c24385c3b07da5a9bc62b73b0b94ac096da3/xxhash-4.1.0.tar.gz"
    sha256 "c9b288e4c1f5dae54417bc8a05e6f6daf505783d916b4783f4dd2f2e7d5db486"
  end

  resource "zstandard" do
    url "https://files.pythonhosted.org/packages/a9/ba/74dc874b4da1f85dd007ab39aa8e3d740638c7f23b771241b91dc55fbff9/zstandard-0.26.0.tar.gz"
    sha256 "f8512a3ab00919f3a0352a02478b342bf33f6e71909a07e68a30a87b16c96471"
  end

  def install
    virtualenv_install_with_resources
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/terllm --version")
  end
end
