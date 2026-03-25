class SetupClaude < Formula
  desc "Claude Code installation and configuration for new Macs"
  homepage "https://github.com/davidwhittington/mac-tools"
  url "https://github.com/davidwhittington/mac-tools/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "ac6e9cf3c15fe7dcccf140352146535c193afc6466f0e63f87905a3e343b4fe9"
  license "MIT"
  version "0.1.0"

  def install
    bin.install "setup-claude/setup-claude.sh" => "setup-claude"
  end

  def caveats
    <<~EOS
      setup-claude automates Claude Code installation and configuration.

      Usage:
        setup-claude                  Interactive setup
        setup-claude --auto           Use all defaults
        setup-claude --statusline minimal
        setup-claude --skip-install   Configure only (already installed)

      Note: Full template rendering requires the configs/templates/claude/
      directory from the mac-security repo. The script works without it
      but some template features will be unavailable.

      Documentation: https://github.com/davidwhittington/mac-tools/tree/main/setup-claude
    EOS
  end

  test do
    assert_match "setup", shell_output("#{bin}/setup-claude --help")
  end
end
