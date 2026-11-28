cask "qampanion" do
  version "0.0.71"
  sha256 "71de7811b5cc7d8ebb479da4c5baf1a1fe0cd44a1c56b161cbacaa6883b63ad1"

  url "https://qampanion.com/releases/Qampanion-#{version}.dmg"
  name "Qampanion"
  desc "UI testing for iOS and Android apps, with a CLI and an MCP server for AI agents"
  homepage "https://qampanion.com/"

  livecheck do
    url "https://qampanion.com/releases/appcast.xml"
    strategy :sparkle
  end

  auto_updates true
  depends_on macos: :tahoe

  app "Qampanion.app"
  binary "#{appdir}/Qampanion.app/Contents/MacOS/QampanionCLI", target: "qampanion"
  binary "#{appdir}/Qampanion.app/Contents/MacOS/QampanionMCP", target: "qampanion-mcp"

  zap trash: [
    "~/Library/Caches/com.qampanion.macos",
    "~/Library/HTTPStorages/com.qampanion.macos",
    "~/Library/HTTPStorages/com.qampanion.macos.binarycookies",
    "~/Library/Preferences/com.qampanion.macos.plist",
    "~/Library/Saved Application State/com.qampanion.macos.savedState",
  ]
end
