# Foyer Homebrew tap

[Foyer](https://foyer.pinweb.io/) manages local development servers and background services on macOS. The cask selects the Apple Silicon or Intel build automatically (macOS 12 or later).

## Install

```sh
brew install --cask pinweb/tap/foyer
```

If Homebrew asks you to trust this cask, review it, then run `brew trust --cask pinweb/tap/foyer` and retry the install.

Use the default app directory: Foyer only starts from `/Applications/Foyer.app`. The cask installs the app, not a shell link. To use the bundled `foyer` CLI, open **Settings → General → Command-line tool → Install link** in Foyer.

## Switch from a manual install or upgrade

Export a backup in **Settings → Config & backups** and keep a copy of your existing configuration (`~/.config/foyer` by default, or the location shown in Settings). Pause CLI use and any automation that calls it, then choose **Stop All Services and Quit** in Foyer. Closing the window or choosing **Quit Foyer** is not enough.

When switching from a manual install, move the old app bundle out of `/Applications` before installing the cask. Do not move or delete your configuration or manually reset the background registration. Open the Brew-installed copy and check that your services are listed before resuming automation.

For an existing Brew install, use `brew upgrade --cask --greedy pinweb/tap/foyer` after the same backup and shutdown steps. Foyer's built-in updater can replace the app outside Brew; use Brew rather than applying updates in the app if you want Brew to manage the installed version.

## Uninstall

Back up your configuration and pause CLI use as above. If you want to remove the optional CLI link, use **Remove link** in Foyer's Command-line tool settings first. Choose **Stop All Services and Quit**, then run:

```sh
brew uninstall --cask pinweb/tap/foyer
```

The cask removes the app bundle without changing Foyer's configuration, backups, background registration, or CLI link. An optional link you leave in place will no longer work without the app. There is no `zap` cleanup.
