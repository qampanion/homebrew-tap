# Qampanion's Homebrew tap

```bash
brew install --cask qampanion/tap/qampanion
```

| Cask | App |
| --- | --- |
| `qampanion` | [Qampanion](https://qampanion.com): UI tests for iOS, Android and macOS apps, with a CLI and an MCP server for AI agents. macOS 26 or later. |

Installing a cask by its full name, as above, also trusts that cask, which Homebrew 6 and later require for non-official taps ([Tap Trust](https://docs.brew.sh/Tap-Trust)). The app goes into `/Applications` and links the `qampanion` and `qampanion-mcp` commands into Homebrew's `bin`.

Qampanion updates itself (Sparkle). Each release also updates this cask, so `brew upgrade --cask --greedy qampanion` finds it too.
