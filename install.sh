#!/usr/bin/env bash
set -euo pipefail

NAME=gta6
SRC="$(cd "$(dirname "$0")" && pwd)/gta6"
DEST="/boot/grub/themes/$NAME"
CFG=/etc/default/grub

if [[ $EUID -ne 0 ]]; then
    exec sudo "$0" "$@"
fi

rm -rf "$DEST"
mkdir -p "$DEST"
cp -r "$SRC"/. "$DEST"/

set_var() {
    local key=$1 value=$2
    if grep -qE "^#?\s*${key}=" "$CFG"; then
        sed -i -E "s|^#?\s*${key}=.*|${key}=${value}|" "$CFG"
    else
        echo "${key}=${value}" >> "$CFG"
    fi
}

cp "$CFG" "$CFG.bak-$NAME"
set_var GRUB_THEME "\"$DEST/theme.txt\""
set_var GRUB_GFXMODE "${1:-1920x1080,auto}"
set_var GRUB_TERMINAL_OUTPUT "\"gfxterm\""

if command -v update-grub >/dev/null; then
    update-grub
else
    grub2-mkconfig -o /boot/grub2/grub.cfg
fi
