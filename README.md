# Homebrew tap for NotepadRR

[NotepadRR](https://github.com/0xymg/notepadrr) is a text and source code editor for Macs with macOS 14 or later and for Linux with glibc 2.35 or later.

```sh
brew install 0xymg/tap/notepadrr
```

This installs the app from the [GitHub releases](https://github.com/0xymg/notepadrr/releases) and the `nrr` command. Macs get the notarized app. On Linux it is the AppImage, which goes to `~/Applications` and into the menu of your desktop.

If NotepadRR is already in Applications on your Mac, quit it and add `--force` to replace that copy. Your settings and unsaved text stay.

Once it is installed, the short name is enough:

```sh
brew upgrade notepadrr            # install a newer version
brew uninstall notepadrr          # keep settings and unsaved text
brew uninstall --zap notepadrr    # move them to the Trash as well
```

On a Mac, `brew upgrade` and `brew uninstall` quit NotepadRR first. On Linux, quit it yourself. It opens again with the same tabs and unsaved text.

## Raising the version

After a release, change these values in [`Casks/notepadrr.rb`](Casks/notepadrr.rb): `version` holds the release and the build number (`"1.0.0-rc.2,82"`), `sha256` has the checksums published next to the files for Apple Silicon (`arm`), Intel Macs (`intel`) and Linux (`arm64_linux` and `x86_64_linux`).
