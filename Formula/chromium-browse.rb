class ChromiumBrowse < Formula
  desc "Simulated browsing traffic generator for any Chromium-based browser"
  homepage "https://github.com/davidwhittington/mac-tools"
  url "https://github.com/davidwhittington/mac-tools/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "ac6e9cf3c15fe7dcccf140352146535c193afc6466f0e63f87905a3e343b4fe9"
  license "MIT"
  version "0.1.0"

  depends_on "python@3.12"

  def install
    venv = libexec/"venv"
    system Formula["python@3.12"].opt_bin/"python3.12", "-m", "venv", venv
    system venv/"bin/pip", "install", "--quiet", "websockets>=12.0", "aiohttp>=3.9"

    libexec.install "chromium-browse/chromium-browse.py"
    (pkgshare).install "chromium-browse/urls.txt.example"

    (bin/"chromium-browse").write <<~EOS
      #!/usr/bin/env bash
      exec "#{venv}/bin/python3" "#{libexec}/chromium-browse.py" "$@"
    EOS
  end

  def caveats
    <<~EOS
      chromium-browse generates simulated browsing traffic through any
      Chromium-based browser running in headless mode via CDP.

      Usage:
        chromium-browse --browser island --urls urls.txt
        chromium-browse --browser chrome --rounds 3
        chromium-browse --list-browsers

      An example urls.txt is at:
        #{pkgshare}/urls.txt.example

      Documentation: https://github.com/davidwhittington/mac-tools/tree/main/chromium-browse
    EOS
  end

  test do
    assert_match "usage", shell_output("#{bin}/chromium-browse --help", 0).downcase
  end
end
