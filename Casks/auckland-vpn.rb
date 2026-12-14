cask "auckland-vpn" do
  version "1.0.0"
  sha256 "304211d21198e471806ffcd848ec09fa1fc2584d78c6c6912d5ab324ce5b7b0d"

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
  depends_on macos: ">= :sonoma"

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
