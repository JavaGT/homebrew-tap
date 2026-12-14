class AucklandVpn < Formula
  desc "Reliable University of Auckland FortiNet VPN CLI wrapper with auto-TOTP"
  homepage "https://github.com/JavaGT/auckland-vpn"
  url "https://github.com/JavaGT/auckland-vpn/archive/refs/tags/menubar-v1.0.0.tar.gz"
  version "1.0.0"
  sha256 "27d57b1d948aa542125c58f99ebe34369a17afac79f6a79fc500f3efb986d4b2"
  license "MIT"

  livecheck do
    url :stable
    regex(/^menubar-v?(\d+(?:\.\d+)+)$/i)
  end

  depends_on :macos
  depends_on "openconnect"

  def install
    bin.install "auckland-vpn"
  end

  def caveats
    <<~EOS
      Run one-time setup to store your UoA username, TOTP secret, and password:
        auckland-vpn setup

      Install the restricted root helper for passwordless connect/disconnect:
        auckland-vpn setup-sudo

      Connect with:
        auckland-vpn start

      For the native macOS menu bar app, install the cask:
        brew install --cask javagt/tap/auckland-vpn
    EOS
  end

  test do
    assert_match "auckland-vpn", shell_output("#{bin}/auckland-vpn --help")
  end
end
