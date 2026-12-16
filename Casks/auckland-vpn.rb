cask "auckland-vpn" do
  version "1.0.2"
  sha256 "be9cb65dda209b8e8f906d82a3b5a9fe4599443bc086661115e9e19f1947c441"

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
