#!/usr/bin/env bash
# bump.sh <cask> <version>: points Casks/<cask>.rb at that version, with the checksum
# GitHub reports for the asset the cask's url names. Needs gh (signed in) and jq.
set -euo pipefail
name=${1:?cask name, like reroute}
version=${2:?version, like 0.2.0}
cask=$(dirname "$0")/Casks/$name.rb
[ -f "$cask" ] || { echo "no $cask" >&2; exit 1; }

# The release and the asset from the cask's url line, with #{version} filled in.
url=$(sed -n 's/^  url "\(.*\)"$/\1/p' "$cask" | sed "s/#{version}/$version/g")
case $url in
  https://github.com/*/releases/download/*) ;;
  *) echo "the cask's url is not a GitHub release asset: $url" >&2; exit 1 ;;
esac
repo=$(printf '%s' "$url" | sed -E 's#https://github.com/([^/]+/[^/]+)/releases/download/.*#\1#')
tag=$(printf '%s' "$url" | sed -E 's#.*/releases/download/([^/]+)/.*#\1#')
asset=${url##*/}

digest=$(gh api "repos/$repo/releases/tags/$tag" --jq ".assets[] | select(.name == \"$asset\") | .digest")
sha=${digest#sha256:}
[ ${#sha} -eq 64 ] || { echo "no checksum for $asset on the $tag release of $repo" >&2; exit 1; }
sed -i.bak -e "s/^  version \".*\"/  version \"$version\"/" -e "s/^  sha256 \".*\"/  sha256 \"$sha\"/" "$cask"
rm "$cask.bak"
echo "Casks/$name.rb now points at $version ($sha)"
