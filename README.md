# Homebrew tap for Reroute

[Reroute](https://digikala.github.io/reroute/) is an HTTP(S) debugging proxy for macOS: the gate your app's traffic runs through.

```bash
brew install --cask digikala/reroute/reroute
```

That installs `Reroute.app` into Applications and puts the `reroute` command, the same app in a terminal, on your PATH.

Reroute is not notarized. If macOS says the app is damaged, install with `--no-quarantine`, or run once:

```bash
xattr -dr com.apple.quarantine /Applications/Reroute.app
```

## Update the cask after a release

```bash
./bump.sh 0.2.0
```

It reads the disk image's checksum from the GitHub release and rewrites `Casks/reroute.rb`; commit and push the result. `brew livecheck reroute` also reports when the release is newer than the cask.
