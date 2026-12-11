#!/usr/bin/env bash
# Optional: install the live QML soot-sprite overlay that belongs to this theme.
# The 60s looping video in backgrounds/ needs nothing; this is for the version
# that wanders interactively.
set -euo pipefail

here=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
src="$here/plugin/perrone.soot-sprites"
dst="${XDG_CONFIG_HOME:-$HOME/.config}/omarchy/plugins/perrone.soot-sprites"

if [[ ! -d $src ]]; then
  echo "plugin/ is missing from this theme checkout" >&2
  exit 1
fi

mkdir -p "$dst"
cp -r "$src/." "$dst/"
omarchy plugin enable perrone.soot-sprites
omarchy restart shell

echo
echo "Installed perrone.soot-sprites."
echo "Pick '26-soot-sprites' as the background (omarchy theme bg-switcher);"
echo "the overlay only appears while that wallpaper is active."
