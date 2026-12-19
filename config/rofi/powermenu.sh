#!/usr/bin/env bash
# Menu d'alimentation via rofi.
choice="$(printf 'Verrouiller\nDéconnexion\nRedémarrer\nÉteindre' \
    | rofi -dmenu -i -p 'session' -l 4)"

case "$choice" in
    Verrouiller) ~/.config/i3/scripts/lock.sh ;;
    Déconnexion) i3-msg exit ;;
    Redémarrer)  systemctl reboot ;;
    Éteindre)    systemctl poweroff ;;
esac
