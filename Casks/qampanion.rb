cask "qampanion" do
  version "0.0.81"
  sha256 "b7385d05f953e2373b49cef44fadc8bc49cb1d1bea49081e89ac789072245411"

  url "https://github.com/qampanion/qampanion/releases/download/v#{version}/Qampanion-#{version}.dmg"
  name "Qampanion"
  desc "UI testing for iOS and Android apps, with a CLI and an MCP server for AI agents"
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
