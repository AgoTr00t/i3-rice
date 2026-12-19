#!/usr/bin/env bash
# Bascule le style du terminal (invite + couleurs kitty).
#   theme.sh parrot | kali | toggle        (sans argument : affiche le style)
CONF="${XDG_CONFIG_HOME:-$HOME/.config}"
STATE="$CONF/i3-rice/theme"
mkdir -p "$CONF/i3-rice"

cur=parrot
[ -r "$STATE" ] && cur="$(cat "$STATE")"

case "${1:-}" in
    parrot|kali) new="$1" ;;
    toggle)      [ "$cur" = parrot ] && new=kali || new=parrot ;;
    apply)       new="$cur" ;;
    "")          echo "style actuel : $cur   (theme parrot | theme kali | theme toggle)"; exit 0 ;;
    *)           echo "usage : theme parrot | kali | toggle" >&2; exit 1 ;;
esac

echo "$new" > "$STATE" || exit 1
cp "$CONF/kitty/themes/$new.conf" "$CONF/kitty/current-theme.conf"
pkill -USR1 -x kitty 2>/dev/null          # kitty relit sa config
[ "${1:-}" = apply ] || notify-send -t 2000 "Terminal" "Style : $new" 2>/dev/null
exit 0
