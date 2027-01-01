#!/bin/bash
# Checks the keys search presses in each window, with stand-ins for the desktop.
set -euo pipefail
here="$(dirname "$(readlink -f "$0")")"
tmp=$(mktemp -d); trap 'rm -rf "${tmp:?}"' EXIT
fail() { echo "FAIL: $1"; exit 1; }
printf '#!/bin/sh\necho "{\\"class\\": \\"$CLASS\\", \\"at\\": [10, 20]}"\n' > "$tmp/hyprctl"
printf '#!/bin/sh\necho "$*"\n' > "$tmp/wtype"
# The 16 pixels search looks at: plain, or with the field's edge at the ninth.
cat > "$tmp/grim" <<'G'
#!/bin/sh
[ "$*" = "-s 1 -t ppm -g 160,23 1x16 -" ] || exit 1
printf 'P6\n1 16\n255\n'
for i in 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16; do
  if [ "$OPEN$i" = yes9 ]; then printf '\100\100\100'; else printf '\020\020\030'; fi
done
G
chmod +x "$tmp"/*
keys() { CLASS=$1 OPEN=${2:-} PATH="$tmp:$PATH" "$here/search" 1 2>/dev/null; }
files="-M ctrl -k l -m ctrl -s 60 -k Escape -s 60 /"
[[ $(keys folio) == "/" ]] || fail "opening in Files"
[[ $(keys folio yes) == "/ -s 60 -k Escape" ]] || fail "closing in Files"
[[ $(keys folio-chooser) == "$files" ]] || fail "opening in a dialog"
[[ $(keys folio-chooser yes) == "$files -s 60 -M ctrl -k a -m ctrl -k BackSpace -s 60 -k Down" ]] || fail "closing in a dialog"
[[ $(keys firefox || true) == "" ]] || fail "typed into another app"
echo "ok: easy-search"
