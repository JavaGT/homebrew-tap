class AucklandVpn < Formula
  desc "Reliable University of Auckland FortiNet VPN CLI wrapper with auto-TOTP"
  homepage "https://github.com/JavaGT/auckland-vpn"
  url "https://github.com/JavaGT/auckland-vpn/archive/refs/tags/menubar-v1.0.6.tar.gz"
  sha256 "3074fe8a816b16fca3dcc53489ceb89d8ca4c3ec83415b272f77d9044d39a404"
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
