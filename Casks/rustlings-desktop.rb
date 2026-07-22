cask "rustlings-desktop" do
  version "0.1.0"
  sha256 "REPLACE_WITH_SHA256_OF_RELEASED_DMG"

  url "https://github.com/jong-kyung/rustlings-desktop/releases/download/v#{version}/Rustlings%20Desktop_#{version}_universal.dmg"
  name "Rustlings Desktop"
  desc "Unofficial desktop GUI for the rustlings Rust exercises"
  homepage "https://github.com/jong-kyung/rustlings-desktop"

  depends_on macos: :big_sur

  app "Rustlings Desktop.app"

  caveats <<~EOS
    Rustlings Desktop is not signed with an Apple Developer ID.

    If macOS blocks the app on first launch:
      1. Open System Settings > Privacy & Security
      2. Scroll down and click "Open Anyway" next to the Rustlings Desktop message

    If macOS instead reports the app is "damaged", remove the quarantine flag:
      xattr -d com.apple.quarantine "/Applications/Rustlings Desktop.app"
  EOS
end
