#!/usr/bin/env bash
# Affiche l'IP du premier tunnel VPN (tun*/wg*). Rien si pas de VPN :
# le module disparaît alors de la barre.
ip -4 -o addr show 2>/dev/null \
    | awk '$2 ~ /^(tun|wg)/ { split($4, a, "/"); print a[1]; exit }'
