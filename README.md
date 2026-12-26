# Gloomco Homebrew tap

Mac apps by Gloomco.

## Hauntling

A launcher and app switcher. Requires macOS 14 or later and Apple silicon.

```sh
brew install --cask gloomco/tap/hauntling
```

If you built Hauntling from source, quit it and delete it from Applications first. Your settings are kept.

To update:

```sh
brew update
brew upgrade --cask hauntling
```

### Not checked by Apple

Hauntling is signed with Gloomco's own certificate, but Apple has not checked (notarized) it. macOS normally blocks such
apps when they are downloaded. This tap removes the download mark while installing, so Hauntling opens without that
warning. Install it only if you trust Gloomco.
