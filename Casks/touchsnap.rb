cask "touchsnap" do
  version "2.19.0"
  sha256 "5479c7d916ac0a4c526434e8c3cdfe1252898ce5fb97a32ce964eb9becc05677"

  url "https://github.com/usmannoor90/touchsnap/releases/download/v#{version}/TouchSnap.zip"
  name "TouchSnap"
  desc "Instant Windows-style tap to click and tap-drag for the trackpad"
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
