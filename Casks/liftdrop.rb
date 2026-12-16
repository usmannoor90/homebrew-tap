cask "liftdrop" do
  version "2.1.0"
  sha256 "a6942547aafaf40aeff9994154a60f9f40eb9e58330ee3db6df64eba880a5102"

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
