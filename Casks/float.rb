cask "float" do
  version "0.6.0"
  sha256 "ad24691372a38f8a11d4c8596363eb7ea1ffbe1a90a3b4bdcb9a200a09e47122"

  url "https://github.com/Rohithgilla12/float/releases/download/v#{version}/Float_#{version}_universal.dmg"
  name "Float"
  desc "Floating scratchpad that saves notes as plain Markdown files"
  homepage "https://float.gilla.fun/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on :macos

  app "Float.app"

  zap trash: [
    "~/Library/Application Support/fun.gilla.float",
    "~/Library/Caches/fun.gilla.float",
    "~/Library/Preferences/fun.gilla.float.plist",
    "~/Library/Saved Application State/fun.gilla.float.savedState",
    "~/Library/WebKit/fun.gilla.float",
  ]
end
