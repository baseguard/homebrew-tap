cask "hangar" do
  version "1.2.0"
  sha256 "00e11bcfa9955d846e13197f5e28feccfb568ed9d3fc7f60901f0888e2670eba"

  url "https://github.com/baseguard/hangar/releases/download/v#{version}/Hangar.dmg"
  name "Hangar"
  desc "Virtual machines with their network traffic watched and filtered"
  homepage "https://github.com/baseguard/hangar"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :golden_gate

  app "Hangar.app"
  binary "#{appdir}/Hangar.app/Contents/Helpers/HangarCLI.app/Contents/MacOS/hangar"

  zap trash: [
    "~/Library/Preferences/io.baseguard.hangar.plist",
    "~/Library/Saved Application State/io.baseguard.hangar.savedState",
  ]
end
