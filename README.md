# genfeedai/homebrew-tap

Homebrew tap for [GenFeed](https://genfeed.ai).

## Install the desktop app

```sh
brew install --cask genfeedai/tap/genfeed
```

The app self-updates in place, so `brew upgrade` is not needed to stay current.

## Uninstall

```sh
brew uninstall --cask --zap genfeed
```

## How this tap is maintained

`Casks/genfeed.rb` is generated, not hand-edited. Every `desktop-v*` tag in
[genfeedai/genfeed.ai](https://github.com/genfeedai/genfeed.ai) renders the cask
from the release manifest — the checksum comes from the exact signed, notarized
disk image that was published — and pushes it here.

Source: `scripts/desktop/render-cask.ts` in the main repository.

Fix cask bugs there; a commit made directly to this repository is overwritten by
the next release.

## Requirements

- macOS 13 (Ventura) or later
- Apple Silicon
