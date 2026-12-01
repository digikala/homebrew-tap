# Digikala's Homebrew tap

Casks and formulae for Digikala's tools. Add the tap once, then install what you need:

```bash
brew tap digikala/tap
```

| Package | Install | What it is |
| --- | --- | --- |
| [Reroute](https://digikala.github.io/reroute/) | `brew install --cask digikala/tap/reroute` | HTTP(S) debugging proxy for macOS, with the `reroute` command on the PATH |

Homebrew asks once to trust a third-party tap: `brew trust digikala/tap`. The apps are signed with a Developer ID and notarized, so they open without a warning.

## Layout

- `Casks/<name>.rb`: macOS apps, installed from their disk images or zips.
- `Formula/<name>.rb`: command-line tools built or downloaded from source.

## Update a cask after a release

Nothing to do: the Bump casks workflow (`.github/workflows/bump.yml`) runs every hour, reads the latest GitHub release of each cask's project and, when the cask is behind, bumps it and pushes the commit. To skip the wait, run it by hand: `gh workflow run bump.yml -R digikala/homebrew-tap`.

It uses `bump.sh`, which also works on its own:

```bash
./bump.sh reroute 0.2.0
```

It takes the cask's name and the new version, reads the asset's checksum from the GitHub release named in the cask, and rewrites `Casks/<name>.rb`; commit and push the result. `brew livecheck --tap digikala/tap` reports casks whose upstream release is newer.

## Add a package

1. Write `Casks/<name>.rb` or `Formula/<name>.rb` (`brew create --cask <url>` or `brew create <url>` gives a start).
2. Check it: `brew style --fix digikala/tap/<name>` and `brew audit --online digikala/tap/<name>`.
3. Install it once from the tap to see it work, then commit and push. Add a row to the table above.
