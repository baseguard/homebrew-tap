cask "hangar" do
  version "1.2.0"
  sha256 "65772c8fb3177ec81f332d5a896032ab0b04e09cf1e2ab1ea659d2cd00174d66"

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
