cask "tuck" do
  version "1.4.18"
  sha256 "7b3c17b46e96f8c77835aca88d50da877c96c312ef039f8826bf31adc46f51ca"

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
