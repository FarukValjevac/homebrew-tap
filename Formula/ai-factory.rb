class AiFactory < Formula
  desc "Team of AI agents that turns a product request into a tested app (Claude Code)"
  homepage "https://github.com/FarukValjevac/AI_Factory"
  url "https://github.com/FarukValjevac/AI_Factory/archive/refs/tags/v1.6.1.tar.gz"
  sha256 "3d31189e9853ea6df001fc1b8431e214db73fdd62b406f47c0e38e60f8e28697"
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
