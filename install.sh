#!/usr/bin/env bash
# Optional: install the live QML soot-sprite overlay that belongs to this theme.
# The looping wallpapers in backgrounds/loops/ need nothing; this is for the
# version the shell drives live.
set -euo pipefail

here=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
slug=$(basename "$here")
src="$here/plugin/perrone.soot-sprites"
dst="${XDG_CONFIG_HOME:-$HOME/.config}/omarchy/plugins/perrone.soot-sprites"
userbg="${XDG_CONFIG_HOME:-$HOME/.config}/omarchy/backgrounds/$slug"

if [[ ! -d $src ]]; then
  echo "plugin/ is missing from this theme checkout" >&2
  exit 1
fi

mkdir -p "$dst" "$userbg"
cp -r "$src/." "$dst/"
omarchy plugin enable perrone.soot-sprites

# The theme's own 12-soot-sprites still has a loops/ clip behind it, so OWE
# would play the video while the overlay also draws. Give the overlay its own
# copy with no loop; only that name activates it.
cp -f "$here/backgrounds/12-soot-sprites.jpg" "$userbg/12-soot-sprites-live.jpg"
omarchy theme bg set "$userbg/12-soot-sprites-live.jpg"
omarchy restart shell

echo
echo "Installed perrone.soot-sprites."
echo "The live entry is '12-soot-sprites-live' in the background switcher;"
echo "the plain '12-soot-sprites' plays the baked 60s video loop instead."
