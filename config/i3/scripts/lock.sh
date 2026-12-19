#!/usr/bin/env bash
# Écran de verrouillage : le fond d'écran actuel, flouté et assombri.
#   lock.sh            verrouille
#   lock.sh --prepare  prépare seulement l'image (appelé au changement de fond)
# Pour déverrouiller : tape ton mot de passe puis Entrée (aucun champ n'est
# affiché, c'est normal avec i3lock).
CONF="${XDG_CONFIG_HOME:-$HOME/.config}"
CACHE="${XDG_CACHE_HOME:-$HOME/.cache}/i3-rice"
FALLBACK="11141c"
mkdir -p "$CACHE"

wall=""
[ -r "$CONF/i3-rice/wallpaper" ] && wall="$(cat "$CONF/i3-rice/wallpaper")"

res="$(xdpyinfo 2>/dev/null | awk '/dimensions:/ { print $2; exit }')"
[ -z "$res" ] && res="$(xrandr 2>/dev/null | sed -n 's/.*current \([0-9]*\) x \([0-9]*\).*/\1x\2/p' | head -n1)"
[ -z "$res" ] && res="1920x1080"

img=""
if [ -f "$wall" ] && command -v convert >/dev/null; then
    key="$(printf '%s|%s|%s' "$wall" "$(stat -c %Y "$wall")" "$res" | md5sum | cut -c1-16)"
    img="$CACHE/lock-$key.png"
    if [ ! -f "$img" ]; then
        rm -f "$CACHE"/lock-*.png
        text=()
        font="$(fc-match -f '%{file}' 'JetBrainsMono Nerd Font:style=Medium' 2>/dev/null)"
        if [ -f "$font" ]; then
            text=(-font "$font" -pointsize 22 -fill '#c8d3e0' -gravity south
                  -annotate +0+70 "$(id -un)  ·  mot de passe puis Entrée")
        fi
        # Flou rapide : on réduit, on floute, on ré-agrandit.
        convert "$wall" -resize "${res}^" -gravity center -extent "$res" \
                -scale 20% -blur 0x2.5 -resize "${res}!" \
                -fill black -colorize 40% "${text[@]}" "$img.tmp.png" 2>/dev/null \
            && mv "$img.tmp.png" "$img"
        [ -f "$img" ] || img=""
    fi
fi

[ "${1:-}" = "--prepare" ] && exit 0

if [ -n "$img" ]; then
    exec i3lock -e -f -i "$img" -c "$FALLBACK"
fi
exec i3lock -e -f -c "$FALLBACK"
