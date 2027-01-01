#!/bin/bash
# Checks the keys search presses in each window, with stand-ins for the desktop.
set -euo pipefail
here="$(dirname "$(readlink -f "$0")")"
tmp=$(mktemp -d); trap 'rm -rf "${tmp:?}"' EXIT
fail() { echo "FAIL: $1"; exit 1; }
printf '#!/bin/sh\nprintf "{\\n    \\"class\\": \\"%%s\\",\\n}\\n" "$CLASS"\n' > "$tmp/hyprctl"
printf '#!/bin/sh\necho "$*"\n' > "$tmp/wtype"
chmod +x "$tmp/hyprctl" "$tmp/wtype"
keys() { CLASS=$1 PATH="$tmp:$PATH" "$here/search" 2>/dev/null; }
[[ $(keys folio) == "/" ]] || fail "Files"
[[ $(keys folio-chooser) == "-k Tab /" ]] || fail "a dialog"
[[ $(keys firefox || true) == "" ]] || fail "typed into another app"
echo "ok: easy-search"
