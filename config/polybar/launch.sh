#!/usr/bin/env bash
# Relance polybar sur chaque écran, en détectant batterie / rétroéclairage.

pkill -x polybar
while pgrep -u "$UID" -x polybar >/dev/null; do sleep 0.2; done

for d in /sys/class/power_supply/*; do
    [ -r "$d/type" ] || continue
    case "$(cat "$d/type")" in
        Battery) [ -z "$BATTERY" ] && BATTERY="$(basename "$d")" ;;
        Mains)   [ -z "$ADAPTER" ] && ADAPTER="$(basename "$d")" ;;
    esac
done
BACKLIGHT_CARD="$(ls /sys/class/backlight 2>/dev/null | head -n1)"
export BATTERY ADAPTER BACKLIGHT_CARD

for m in $(polybar --list-monitors | cut -d: -f1); do
    MONITOR="$m" polybar --reload main >/tmp/polybar-"$m".log 2>&1 &
done
