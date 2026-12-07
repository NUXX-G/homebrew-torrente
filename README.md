# Homebrew tap for Torrente

[Torrente](https://github.com/NUXX-G/torrente) is a BitTorrent client for the terminal that
works only over I2P.

```sh
brew install NUXX-G/torrente/torrente
```

The formula installs the release archive (signed with minisign, checked by SHA-256) with
`torrente` and its bundled I2P router (i2pd). Update with `brew upgrade torrente`.

The formula is generated for each release by `scripts/package-manifests.js` in the main
repository. Please report problems there.
