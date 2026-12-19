#!/usr/bin/env bash
# Menu « Paramètres » : un point d'entrée unique vers les outils de réglage.
# Ouvert avec Super+p. Une entrée n'apparaît que si son outil est installé.
CONF="${XDG_CONFIG_HOME:-$HOME/.config}"
TERM_CMD="kitty -e"

entries=()
add() { entries+=("$1"); }                 # libellé
has() { command -v "$1" >/dev/null 2>&1; }

has pavucontrol  && add "  Son (volume, sortie, micro)"
has alsamixer    && add "  Son : mixeur en terminal"
has nmtui        && add "  Réseau / Wi-Fi"
has blueman-manager && add "  Bluetooth"
has arandr       && add "  Écrans, résolution"
has lxappearance && add "  Apparence (thème, icônes, polices)"
add "  Fond d'écran"
add "  Style du terminal (Parrot / Kali)"
add "  Clavier : us"
add "  Clavier : fr"
add "  Effets : mode léger (sans flou)"
add "  Effets : mode complet (flou)"
has thunar       && add "  Fichiers"
add "  Session (verrouiller, éteindre)"

choice="$(printf '%s\n' "${entries[@]}" | rofi -dmenu -i -p 'paramètres' -l "${#entries[@]}")"
[ -z "$choice" ] && exit 0

case "$choice" in
    *"Son (volume"*)        exec pavucontrol ;;
    *"mixeur en terminal"*) exec $TERM_CMD alsamixer ;;
    *"Réseau"*)             exec $TERM_CMD nmtui ;;
    *"Bluetooth"*)          exec blueman-manager ;;
    *"Écrans"*)             exec arandr ;;
    *"Apparence"*)          exec lxappearance ;;
    *"Fond d'écran"*)       exec "$CONF/i3/scripts/wallpaper.sh" pick ;;
    *"Style du terminal"*)  exec "$CONF/i3/scripts/theme.sh" toggle ;;
    *"Clavier : us"*)       setxkbmap us && notify-send "Clavier" "Disposition : us" ;;
    *"Clavier : fr"*)       setxkbmap fr && notify-send "Clavier" "Disposition : fr" ;;
    *"mode léger"*)         "$CONF/picom/launch.sh" leger && notify-send "Effets" "Mode léger : transparence sans flou" ;;
    *"mode complet"*)       "$CONF/picom/launch.sh" complet && notify-send "Effets" "Mode complet : flou activé" ;;
    *"Fichiers"*)           exec thunar ;;
    *"Session"*)            exec "$CONF/rofi/powermenu.sh" ;;
esac
