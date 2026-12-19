#!/usr/bin/env bash
# Lance picom en choisissant le mode adapté à la machine.
#   - carte graphique utilisable : rendu GLX, transparence + flou
#   - rendu logiciel (VM sans accélération 3D) : xrender sans flou, sinon le
#     flou est calculé par le processeur et la machine rame ou se fige.
# Pour forcer un mode :  ~/.config/picom/launch.sh leger   ou   ... complet
CONF="${XDG_CONFIG_HOME:-$HOME/.config}/picom/picom.conf"
MODE_FILE="${XDG_CONFIG_HOME:-$HOME/.config}/i3-rice/picom-mode"
mkdir -p "$(dirname "$MODE_FILE")"

case "${1:-}" in
    leger|complet) echo "$1" > "$MODE_FILE" ;;
    auto)          rm -f "$MODE_FILE" ;;
esac
mode="auto"
[ -r "$MODE_FILE" ] && mode="$(cat "$MODE_FILE")"

if [ "$mode" = auto ]; then
    mode=complet
    if command -v glxinfo >/dev/null; then
        glxinfo -B 2>/dev/null | grep -qiE 'llvmpipe|softpipe|swrast|software' && mode=leger
    elif [ "$(systemd-detect-virt 2>/dev/null)" != "none" ]; then
        mode=leger          # VM et impossible de vérifier : on reste prudent
    fi
fi

pkill -x picom
while pgrep -u "$UID" -x picom >/dev/null; do sleep 0.2; done

light=(--backend xrender --blur-method none --no-fading-openclose)
if [ "$mode" = leger ]; then
    picom --config "$CONF" "${light[@]}" >/tmp/picom.log 2>&1 &
    exit 0
fi

extra=()
# picom 9.x : le flou dual_kawase demande ce drapeau (inutile ensuite).
case "$(picom --version 2>/dev/null)" in
    v9*|9*) extra+=(--experimental-backends) ;;
esac
picom --config "$CONF" "${extra[@]}" >/tmp/picom.log 2>&1 &
sleep 1.5
if ! pgrep -u "$UID" -x picom >/dev/null; then
    picom --config "$CONF" "${light[@]}" >>/tmp/picom.log 2>&1 &
fi
