class AiFactory < Formula
  desc "Team of AI agents that turns a product request into a tested app (Claude Code)"
  homepage "https://github.com/FarukValjevac/AI_Factory"
  url "https://github.com/FarukValjevac/AI_Factory/archive/refs/tags/v0.18.2.tar.gz"
  sha256 "8e2e24e0a142005d28e5b247fdbe7c62134087b9a16a70c743e09530cff0b1fd"
  license "MIT"

  depends_on "node"

  def install
    # The CLI finds its roles, hooks and templates next to itself: install the whole release, dot folders included.
    libexec.install Dir["*", ".claude", ".claude-plugin"]
    (bin/"ai-factory").write <<~SH
      #!/bin/sh
      exec "#{Formula["node"].opt_bin}/node" "#{libexec}/factory/bin/factory.mjs" "$@"
    SH
  end

  def caveats
    <<~EOS
      Needs Claude Code (https://code.claude.com) and the GitHub CLI, both logged in.
      In a project folder: ai-factory init, then ai-factory kickoff. Guide:
        https://github.com/FarukValjevac/AI_Factory/blob/main/docs/usage-guide.md
    EOS
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/ai-factory --version").strip
  end
end
