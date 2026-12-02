# kresohr Homebrew tap

## OpenCode Office OS

```bash
brew tap kresohr/tap
brew trust kresohr/tap
brew install --cask opencode-office-os
```

`brew trust` is required by Homebrew 7+ for third-party taps.

macOS on Apple Silicon (arm64) is required. The v1 build is ad-hoc signed but
not notarized; on first launch use **System Settings → Privacy & Security →
Open Anyway** if macOS blocks it.

Source: <https://github.com/kresohr/opencode-office-agents>
