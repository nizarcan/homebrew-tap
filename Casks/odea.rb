cask "odea" do
  version "0.4.0"
  sha256 "63c4e7ab959e9a764bf22e57284d4dbf740f8188003aa015b51eb5c8dd5feb06"

  url "https://github.com/nizarcan/odea-desktop/releases/download/v#{version}/odea-v#{version}-macos-universal.dmg"
  name "Odea"
  desc "Native Navidrome client"
  homepage "https://github.com/nizarcan/odea-desktop"

  livecheck do
    url :url
    strategy :github_latest
  end

  # Info.plist asks for macOS 11, older than any macOS Homebrew supports.
  depends_on :macos

  app "Odea.app"
  # The command controls the running app: odea now-playing, odea next.
  binary "#{appdir}/Odea.app/Contents/MacOS/Odea", target: "odea"

  zap trash: [
    "~/Library/Application Support/io.github.nizarcan.odea",
    "~/Library/Caches/io.github.nizarcan.odea",
  ]
end
