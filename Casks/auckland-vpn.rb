cask "auckland-vpn" do
  version "1.0.5"
  sha256 "3ba5b4f5ef760eef4f6b48f9e396053ffdc03f41141f65bb548707d1fc6bf785"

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
