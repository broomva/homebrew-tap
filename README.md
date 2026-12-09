# Broomva Homebrew Tap

Official Homebrew tap for macOS apps and CLI tools built by [Broomva](https://github.com/broomva).

## Usage

### Sotto

Native macOS (Apple Silicon, macOS 14.2+) live meeting intelligence and T3 Code workspace copilot.

```bash
brew install --cask --no-quarantine broomva/tap/sotto
open /Applications/Sotto.app
```

> **Gatekeeper note:** Current releases are ad-hoc signed while Apple Developer ID notarization is pending, so `--no-quarantine` is required on first install. Once Developer ID notarization is enabled, standard `brew install --cask broomva/tap/sotto` will work without flags.

### Upgrade

```bash
brew upgrade --cask --no-quarantine broomva/tap/sotto
```

### Uninstall

```bash
brew uninstall --cask sotto
# Optional: remove local settings and call history
brew uninstall --cask --zap sotto
```
