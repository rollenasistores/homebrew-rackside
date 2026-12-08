# Rackside for Homebrew

[Rackside](https://rackside.cloud) is a Mac app for managing Linux servers over SSH.

```sh
brew install --cask rollenasistores/rackside/rackside
```

Homebrew asks you to trust this tap the first time, because it is not one of its own.

Rackside is not notarized by Apple yet. Installing it this way clears the quarantine flag, so it opens the first time without a visit to System Settings.

After that the app keeps itself up to date. `brew upgrade --cask --greedy rackside` also works.

To remove it, with `--zap` to delete its settings and saved servers as well:

```sh
brew uninstall --cask rackside
```

The source is at [rollenasistores/rackside](https://github.com/rollenasistores/rackside).
