class AucklandVpn < Formula
  desc "Reliable University of Auckland FortiNet VPN CLI wrapper with auto-TOTP"
  homepage "https://github.com/JavaGT/auckland-vpn"
  url "https://github.com/JavaGT/auckland-vpn/archive/refs/tags/menubar-v1.0.4.tar.gz"
  sha256 "f0bca5c23abc59b11566531e14b19ab9a309bff320e1a6f2ba9608be86a2d83d"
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
