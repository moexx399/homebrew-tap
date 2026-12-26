# moexx399/homebrew-tap

Homebrew tap for [moexx399](https://github.com/moexx399) tools.

```bash
brew tap moexx399/tap
brew trust --cask moexx399/tap/vaultctx   # Homebrew 6+ requires trusting non-official taps
brew install --cask vaultctx
brew trust --cask moexx399/tap/vaultui    # Homebrew 6+ requires trusting non-official taps
brew install --cask vaultui
brew trust --cask moexx399/tap/ghstat     # Homebrew 6+ requires trusting non-official taps
brew install --cask ghstat
```

The files in `Casks/` and `Formula/` are kept current by the `update packages` workflow; don't change
versions, URLs or hashes by hand. Every 4 hours (or when run from the Actions tab) it looks for a newer
release of each tool in `scripts/packages.json`, checks the downloads against the release's
`checksums.txt` and, for vaultctx and vaultui, their build attestation. It installs the result on macOS
and Linux, and only then pushes it. The tools' own repos need no access to this one.

GitHub turns scheduled workflows off after 60 days without activity in a public repo. If updates stop,
turn the workflow back on in the Actions tab.
