cask "qampanion" do
  version "0.0.83"
  sha256 "fae76513a3f745984b9cdd141d5db36c2d3f091d8e3a58da9e817bf58335d3e8"

  url "https://github.com/qampanion/qampanion/releases/download/v#{version}/Qampanion-#{version}.dmg"
  name "Qampanion"
  desc "UI testing for mobile and desktop apps, with a CLI and MCP server for AI agents"
  homepage "https://qampanion.com/"

  livecheck do
    url "https://github.com/qampanion/qampanion/releases/latest/download/appcast.xml"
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
