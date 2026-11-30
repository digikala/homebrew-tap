#!/usr/bin/env bash
# bump.sh <version>: points the cask at that release of digikala/reroute, with the
# disk image's checksum as GitHub reports it. Needs gh (signed in) and jq.
set -euo pipefail
version=${1:?version, like 0.2.0}
digest=$(gh api "repos/digikala/reroute/releases/tags/v$version" \
  --jq '.assets[] | select(.name == "Reroute-'"$version"'-arm64.dmg") | .digest')
sha=${digest#sha256:}
[ ${#sha} -eq 64 ] || { echo "no checksum for Reroute-$version-arm64.dmg on the v$version release" >&2; exit 1; }
cask=$(dirname "$0")/Casks/reroute.rb
sed -i.bak -e "s/^  version \".*\"/  version \"$version\"/" -e "s/^  sha256 \".*\"/  sha256 \"$sha\"/" "$cask"
rm "$cask.bak"
echo "Casks/reroute.rb now points at $version ($sha)"
