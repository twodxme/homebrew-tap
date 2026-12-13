cask "tuck" do
  version "1.4.21"
  sha256 "3380239a896b06e4be7d4d72ac853e84f88605a9baa8371105441c01377a23bb"

  url "https://github.com/twodxme/macos-tuck/releases/download/v#{version}/Tuck.zip"
  name "Tuck"
  desc "Hide rarely used menu bar icons behind a divider"
  homepage "https://github.com/twodxme/macos-tuck"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "Tuck.app"

  uninstall quit: "com.twodxme.tuck"

  zap trash: [
    "~/Library/Caches/com.twodxme.tuck",
    "~/Library/HTTPStorages/com.twodxme.tuck",
    "~/Library/Preferences/com.twodxme.tuck.plist",
  ]

  caveats <<~EOS
    Tuck is signed with its own certificate but not notarized, so macOS
    blocks its first launch.
    Open it once, then click Open Anyway in
    System Settings → Privacy & Security.

    Hold ⌘ and drag menu bar icons to the left of Tuck's divider to tuck them.
    Right-click the arrow for Tuck's menu and Settings.
  EOS
end
