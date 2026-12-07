cask "navifast" do
  version "0.2.2"
  sha256 "ecc38aaa55cce4c2219df507a7aa7df070b24e1a4046a90c51e14b73fd436340"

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
