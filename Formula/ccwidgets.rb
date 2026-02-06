class Ccwidgets < Formula
  desc "Claude Code statusline widgets: usage pacing, context %, git stats"
  homepage "https://github.com/vitto32/ccwidgets"
  url "https://github.com/vitto32/ccwidgets.git", tag: "v0.1.0"
  license "MIT"

  depends_on "python@3"
  depends_on "jq" => :recommended

  def install
    # Core pacing engine
    bin.install "scripts/claude-pace/claude-pace"

    # Bash widgets
    bin.install "scripts/claude-usage-widget/claude-usage-widget.sh"
    bin.install "scripts/context-pct/context-pct.sh"
    bin.install "scripts/git-files/git-files.sh"
    bin.install "scripts/git-lines/git-lines.sh"

    # Unified CLI wrapper
    bin.install "ccuse"
  end

  test do
    assert_match "ccuse", shell_output("#{bin}/ccuse --help")
  end
end
