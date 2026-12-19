#!/usr/bin/env bash
# Lance picom ; si le rendu GLX échoue (VM, pilote absent), repli sur
# xrender sans flou pour garder au moins la transparence.
CONF="${XDG_CONFIG_HOME:-$HOME/.config}/picom/picom.conf"
pkill -x picom
while pgrep -u "$UID" -x picom >/dev/null; do sleep 0.2; done

extra=()
# picom 9.x : le flou dual_kawase demande ce drapeau (inutile ensuite).
case "$(picom --version 2>/dev/null)" in
    v9*|9*) extra+=(--experimental-backends) ;;
esac

picom --config "$CONF" "${extra[@]}" >/tmp/picom.log 2>&1 &
sleep 1.5
if ! pgrep -u "$UID" -x picom >/dev/null; then
    picom --config "$CONF" --backend xrender --blur-method none \
        >>/tmp/picom.log 2>&1 &
fi
