cask "liftdrop" do
  version "2.6.1"
  sha256 "a6bb346d43ba4cd4c205daa3f8313f9029aa3fa692d4205952efe3c85bcf97b7"

  url "https://github.com/usmannoor90/liftdrop/releases/download/v#{version}/LiftDrop.zip"
  name "LiftDrop"
  desc "Instant Windows-style tap to click and tap-drag for the trackpad"
  homepage "https://usmannoor90.github.io/liftdrop/"

  depends_on macos: :ventura

  app "LiftDrop.app"

  uninstall quit: "io.github.usmannoor90.Tapwise"

  zap trash: [
    "~/Library/Application Support/Tapwise",
    "~/Library/Caches/io.github.usmannoor90.Tapwise.lock",
    "~/Library/Preferences/io.github.usmannoor90.Tapwise.plist",
  ]

  caveats <<~EOS
    LiftDrop (formerly Tapwise) is not signed with a paid Apple certificate.
    The first time you open it, macOS warns: click Done, then System Settings >
    Privacy & Security > Open Anyway. Then allow LiftDrop in Accessibility and
    turn off the macOS "Tap to click" and "Use trackpad for dragging" settings.
    The LiftDrop window walks you through it.
  EOS
end
