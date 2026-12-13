cask "tapwise" do
  version "2.0.2"
  sha256 "dd55df0a8f6772e3d1104d6b5d1f88a79a606360bc635ebacf3eada65fab1f07"

  url "https://github.com/usmannoor90/tapwise/releases/download/v#{version}/Tapwise.zip"
  name "Tapwise"
  desc "Instant Windows-style tap to click and tap-drag for the trackpad"
  homepage "https://usmannoor90.github.io/tapwise/"

  depends_on macos: :ventura

  app "Tapwise.app"

  uninstall quit: "io.github.usmannoor90.Tapwise"

  zap trash: [
    "~/Library/Caches/io.github.usmannoor90.Tapwise.lock",
    "~/Library/Preferences/io.github.usmannoor90.Tapwise.plist",
  ]

  caveats <<~EOS
    Tapwise is not signed with a paid Apple certificate. The first time you
    open it, macOS warns: click Done, then System Settings > Privacy & Security
    > Open Anyway. Then allow Tapwise in Accessibility and turn off the macOS
    "Tap to click" and "Use trackpad for dragging" settings. The Tapwise window
    walks you through it.
  EOS
end
