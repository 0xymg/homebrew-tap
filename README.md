# Homebrew tap for NotepadRR

[NotepadRR](https://github.com/0xymg/notepadrr) is a text and source code editor for Apple Silicon Macs with macOS 14 or later.

```sh
brew install 0xymg/tap/notepadrr
```

This installs the notarized app from the [GitHub releases](https://github.com/0xymg/notepadrr/releases) and the `nrr` command.

If NotepadRR is already in Applications, quit it and add `--force` to replace that copy. Your settings and unsaved text stay.

Once it is installed, the short name is enough:

```sh
brew upgrade notepadrr            # install a newer version
brew uninstall notepadrr          # keep settings and unsaved text
brew uninstall --zap notepadrr    # move them to the Trash as well
```

`brew upgrade` and `brew uninstall` quit NotepadRR first. It opens again with the same tabs and unsaved text.

## Raising the version

After a release, change two lines in [`Casks/notepadrr.rb`](Casks/notepadrr.rb): `version` holds the release and the build number (`"1.0.0-rc.2,82"`), `sha256` is the checksum published next to the disk image.
