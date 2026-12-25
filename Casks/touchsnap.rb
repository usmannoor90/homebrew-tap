cask "touchsnap" do
  version "2.22.0"
  sha256 "0e3a03ae1e0174c0d2f6e5ac2d1a2114f5c28ad8f04932155e54bc5d267adc22"

  url "https://github.com/usmannoor90/touchsnap/releases/download/v#{version}/TouchSnap.zip"
  name "TouchSnap"
  desc "Instant tap to click and tap-drag, plus cut, paste and paths in Finder"
  homepage "https://usmannoor90.github.io/touchsnap/"

  depends_on macos: :ventura

  app "TouchSnap.app"

  uninstall quit: "io.github.usmannoor90.Tapwise"

  zap trash: [
    "~/Library/Application Support/Tapwise",
    "~/Library/Caches/io.github.usmannoor90.Tapwise.lock",
    "~/Library/Preferences/io.github.usmannoor90.Tapwise.plist",
  ]

  caveats <<~EOS
    TouchSnap (formerly LiftDrop) is not signed with a paid Apple certificate.
    The first time you open it, macOS warns: click Done, then System Settings >
    Privacy & Security > Open Anyway. Then allow TouchSnap in Accessibility and
    turn off the macOS "Tap to click" and "Use trackpad for dragging" settings.
    The TouchSnap window walks you through it.
  EOS
end
