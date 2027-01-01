#!/bin/bash
# Checks folio-plugin in a throwaway home.
set -euo pipefail
here="$(dirname "$(readlink -f "$0")")"
id=$(jq -r .id "$here/manifest.json")
tmp=$(mktemp -d); trap 'rm -rf "${tmp:?}"' EXIT
export XDG_DATA_HOME="$tmp/data" XDG_CONFIG_HOME="$tmp/config"
dest="$XDG_DATA_HOME/folio/plugins/$id"; json="$XDG_CONFIG_HOME/omarchy/shell.json"
mkdir -p "$(dirname "$json")"
fail() { echo "FAIL: $1"; exit 1; }

"$here/folio-plugin" install; diff -r -x .installed-by-omarchy "$here/folio/$id" "$dest" || fail "install"
touch "$dest/stale"; "$here/folio-plugin" install; [[ ! -e $dest/stale ]] || fail "update"
echo "{\"plugins\":[{\"id\":\"$id\"}]}" > "$json"; "$here/folio-plugin" remove; [[ -d $dest ]] || fail "removed while enabled"
echo '{broken' > "$json"; "$here/folio-plugin" remove; [[ -d $dest ]] || fail "removed on unreadable settings"
echo '{"plugins":[]}' > "$json"; "$here/folio-plugin" remove; [[ ! -e $dest ]] || fail "kept after disable"
mkdir -p "$dest"; echo mine > "$dest/own"
! "$here/folio-plugin" install 2>/dev/null || fail "replaced someone else's folder"
"$here/folio-plugin" remove; [[ -f $dest/own ]] || fail "deleted someone else's folder"
echo "ok: $id"
