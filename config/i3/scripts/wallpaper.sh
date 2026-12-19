#!/usr/bin/env bash
# Fonds d'écran : dépose tes images dans ~/Pictures/wallpapers/
#   wallpaper.sh          remet le dernier fond choisi (au démarrage)
#   wallpaper.sh next     fond suivant
#   wallpaper.sh prev     fond précédent
#   wallpaper.sh pick     menu rofi avec miniatures
CONF="${XDG_CONFIG_HOME:-$HOME/.config}"
STATE="$CONF/i3-rice/wallpaper"
mkdir -p "$CONF/i3-rice"

shopt -s nullglob nocaseglob
walls=()
for d in "$HOME/Pictures/wallpapers" "$HOME/Images/wallpapers"; do
    for f in "$d"/*.{jpg,jpeg,png,webp}; do walls+=("$f"); done
done
shopt -u nocaseglob

if [ "${#walls[@]}" -eq 0 ]; then
    xsetroot -solid "#11141c"
    exit 0
fi

cur=""
[ -r "$STATE" ] && cur="$(cat "$STATE")"
idx=0
for i in "${!walls[@]}"; do
    [ "${walls[$i]}" = "$cur" ] && idx=$i
done
n=${#walls[@]}

case "${1:-restore}" in
    next) idx=$(( (idx + 1) % n )) ;;
    prev) idx=$(( (idx - 1 + n) % n )) ;;
    pick)
        choice="$(for f in "${walls[@]}"; do
                      printf '%s\0icon\x1f%s\n' "$(basename "$f")" "$f"
                  done | rofi -dmenu -i -p 'fond' -show-icons -theme-str '
                      window { width: 900px; }
                      listview { columns: 3; lines: 3; spacing: 10px; flow: horizontal; }
                      element { orientation: vertical; padding: 10px; }
                      element-icon { size: 150px; }
                      element-text { horizontal-align: 0.5; }')"
        [ -z "$choice" ] && exit 0
        for i in "${!walls[@]}"; do
            [ "$(basename "${walls[$i]}")" = "$choice" ] && idx=$i
        done
        ;;
esac

echo "${walls[$idx]}" > "$STATE"
# Prépare l'image de l'écran de verrouillage en arrière-plan.
( "$CONF/i3/scripts/lock.sh" --prepare >/dev/null 2>&1 & )
exec feh --no-fehbg --bg-fill "${walls[$idx]}"
