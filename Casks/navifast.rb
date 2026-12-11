cask "navifast" do
  version "0.2.3"
  sha256 "8b195644275c4f5353ae049941938cbb125102e0c566cd797940d1fba3aa7b73"

  url "https://github.com/nizarcan/navifast/releases/download/v#{version}/navifast-v#{version}-macos-universal.dmg"
  name "Navifast"
  desc "Native Navidrome client"
  homepage "https://github.com/nizarcan/navifast"

  livecheck do
    url :url
    strategy :github_latest
  end

  # Info.plist asks for macOS 11, older than any macOS Homebrew supports.
  depends_on :macos

  app "Navifast.app"
  # The command controls the running app: navifast now-playing, navifast next.
  binary "#{appdir}/Navifast.app/Contents/MacOS/Navifast", target: "navifast"

  zap trash: [
    "~/Library/Application Support/io.github.nizarcan.navifast",
    "~/Library/Caches/io.github.nizarcan.navifast",
  ]
end
