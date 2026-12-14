cask "auckland-vpn" do
  version "1.0.1"
  sha256 "16d4ea86f50213e987598fd9da5aa65a37f6d2440bb924d692e1394034dab954"

  url "https://github.com/JavaGT/auckland-vpn/releases/download/menubar-v#{version}/AucklandVPN.zip"
  name "Auckland VPN"
  desc "Native macOS menu bar app for the University of Auckland FortiNet VPN"
  homepage "https://github.com/JavaGT/auckland-vpn"

  livecheck do
    url :url
    regex(/^menubar-v?(\d+(?:\.\d+)+)$/i)
    strategy :github_latest
  end

  depends_on formula: "openconnect"
  depends_on macos: :sonoma

  app "Auckland VPN.app"

  zap trash: [
    "~/.config/auckland-vpn",
    "~/.local/state/auckland-vpn",
    "~/Library/Application Support/Auckland VPN",
    "~/Library/Preferences/com.github.javagt.AucklandVPN.plist",
  ]

  caveats <<~EOS
    If macOS Gatekeeper warns on first launch (ad-hoc signed release), clear
    quarantine or allow it in System Settings -> Privacy & Security:
      xattr -cr "/Applications/Auckland VPN.app"

    For the command-line tool as well:
      brew install javagt/tap/auckland-vpn
  EOS
end
