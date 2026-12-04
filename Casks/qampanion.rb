cask "qampanion" do
  version "0.0.72"
  sha256 "6750abe0edf4b96fcc02b6f8ecbe0069543ede98532be270c5d1c77ca9b4a834"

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
