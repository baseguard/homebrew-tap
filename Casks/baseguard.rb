cask "baseguard" do
  version "0.4.4"
  sha256 "10841460289176cf159823f2628d346cad83d65ebaf2a0480301076f0e28f6f6"

  url "https://github.com/baseguard/baseguard-release/releases/download/v#{version}/bg-darwin-arm64.pkg"
  name "Baseguard"
  desc "Zero-trust mesh network connecting devices peer to peer"
  homepage "https://github.com/baseguard/baseguard-release"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on :macos

  pkg "bg-darwin-arm64.pkg"

  uninstall launchctl: "net.baseguard.daemon",
            quit:      "net.baseguard.desktop",
            pkgutil:   "net.baseguard.desktop",
            delete:    [
              "/Library/LaunchDaemons/net.baseguard.daemon.plist",
              "/usr/local/bin/baseguard",
            ]

  zap delete: [
    "/var/lib/baseguard",
    "/var/log/baseguard",
    "/var/run/baseguard",
  ]
end
