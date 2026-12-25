cask "feathermost" do
  version "0.1.0"
  sha256 "1407800415c3c30b09ee5ac2fdacea65f6789d835d91a53e6b3fc495429caa52"

  url "https://github.com/nizarcan/feathermost/releases/download/v#{version}/feathermost-v#{version}-macos-arm64.dmg"
  name "Feathermost"
  desc "Native Mattermost client"
  homepage "https://github.com/nizarcan/feathermost"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Feathermost.app"

  zap trash: [
    "~/Library/Application Support/com.feathermost.desktop",
    "~/Library/Application Support/Feathermost",
  ]
end
