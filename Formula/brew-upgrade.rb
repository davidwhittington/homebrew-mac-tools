class BrewUpgrade < Formula
  desc "Automated Homebrew package updater with change logging"
  homepage "https://github.com/davidwhittington/mac-tools"
  url "https://github.com/davidwhittington/mac-tools/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "ac6e9cf3c15fe7dcccf140352146535c193afc6466f0e63f87905a3e343b4fe9"
  license "MIT"
  version "0.1.0"

  def install
    bin.install "brew-upgrade/brew-upgrade.sh" => "brew-upgrade"
  end

  def caveats
    <<~EOS
      brew-upgrade updates all Homebrew packages and logs what changed.

      Usage:
        brew-upgrade              Interactive mode
        brew-upgrade --dry-run    Preview upgrades without installing
        brew-upgrade --no-casks   Formulae only
        brew-upgrade --confirm    Skip confirmation prompt

      Documentation: https://github.com/davidwhittington/mac-tools/tree/main/brew-upgrade
    EOS
  end

  test do
    assert_match "brew-upgrade", shell_output("#{bin}/brew-upgrade --help")
  end
end
