#!/usr/bin/env bash
# Machine virtuelle : lance l'agent qui partage le presse-papiers avec
# l'hôte (et adapte la taille de l'écran). Sans effet sur un vrai PC.
# i3 ne démarre pas ces agents tout seul, contrairement à KDE ou MATE.

# VirtualBox
if command -v VBoxClient-all >/dev/null; then
    pgrep -u "$UID" -x VBoxClient >/dev/null || VBoxClient-all
elif command -v VBoxClient >/dev/null; then
    pgrep -u "$UID" -x VBoxClient >/dev/null || VBoxClient --clipboard
fi

# VMware
if command -v vmware-user >/dev/null; then
    pgrep -u "$UID" -f 'vmtoolsd.*vmusr' >/dev/null || vmware-user
fi

# QEMU / virt-manager / GNOME Boxes
if command -v spice-vdagent >/dev/null; then
    pgrep -u "$UID" -x spice-vdagent >/dev/null || spice-vdagent
fi
exit 0
