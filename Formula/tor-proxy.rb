class TorProxy < Formula
  desc "Tor-based internet anonymizer for macOS — routes traffic via SOCKS proxy"
  homepage "https://github.com/davidwhittington/mac-tools"
  url "https://github.com/davidwhittington/mac-tools/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "ac6e9cf3c15fe7dcccf140352146535c193afc6466f0e63f87905a3e343b4fe9"
  license "MIT"
  version "0.1.0"

  depends_on "tor"

  def install
    bin.install "tor-proxy/tor-proxy"
  end

  def caveats
    <<~EOS
      tor-proxy routes macOS system traffic through the Tor network
      by configuring the SOCKS proxy on your active network interface.

      Usage:
        tor-proxy enable     Start Tor and route traffic through it
        tor-proxy disable    Stop Tor and restore direct connections
        tor-proxy status     Show connection state and external IP
        tor-proxy newid      Request a new Tor circuit (new exit IP)

      Notes:
        - enable/disable prompt for your password (networksetup needs admin)
        - Not all apps honor the system SOCKS proxy (see docs for details)

      Documentation: https://github.com/davidwhittington/mac-tools/tree/main/tor-proxy
    EOS
  end

  test do
    assert_match "Usage: tor-proxy", shell_output("#{bin}/tor-proxy")
  end
end
