#!/usr/bin/env bash
# Installe i3 + polybar + picom + kitty + rofi + dunst + tmux et copie les configs.
# Cible : Parrot OS, Kali, Debian (apt). Ne supprime pas ton bureau actuel.
set -u

REPO="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CONF="${XDG_CONFIG_HOME:-$HOME/.config}"
BACKUP="$HOME/.config-backup-$(date +%Y%m%d-%H%M%S)"

say() { printf '\n\033[1;32m==>\033[0m %s\n' "$*"; }
warn() { printf '\033[1;33m[!]\033[0m %s\n' "$*"; }

if [ "$(id -u)" -eq 0 ]; then
    warn "Lance ce script avec ton utilisateur normal (pas root, pas sudo)."
    exit 1
fi
if ! command -v apt-get >/dev/null; then
    warn "apt introuvable : ce script vise Parrot / Kali / Debian."
    exit 1
fi

# ── 1. Paquets ───────────────────────────────────────────────
PKGS=(
    xserver-xorg xinit i3-wm i3lock imagemagick x11-utils
    polybar rofi picom kitty tmux dunst libnotify-bin feh zsh
    brightnessctl pulseaudio-utils flameshot thunar lxappearance
    network-manager fonts-jetbrains-mono curl unzip fontconfig mesa-utils
    pavucontrol arandr
)
# Attend jusqu'à 3 minutes si une autre installation tient le verrou
# (mises à jour automatiques juste après le démarrage, par exemple).
APT=(sudo DEBIAN_FRONTEND=noninteractive apt-get -o DPkg::Lock::Timeout=180)
APT_LOG="$(mktemp)"

say "Installation des paquets (sudo)"
"${APT[@]}" update || warn "apt update a échoué : vérifie ta connexion internet."
MISSING=()
if ! "${APT[@]}" install -y "${PKGS[@]}"; then
    warn "Installation groupée impossible, essai paquet par paquet"
    for p in "${PKGS[@]}"; do
        if ! "${APT[@]}" install -y "$p" </dev/null >"$APT_LOG" 2>&1; then
            MISSING+=("$p")
            warn "échec pour $p :"
            tail -n 3 "$APT_LOG" | sed 's/^/      /'
        fi
    done
fi
rm -f "$APT_LOG"
if [ "${#MISSING[@]}" -gt 0 ]; then
    warn "Paquets non installés : ${MISSING[*]}"
fi

# Sans ces programmes le bureau ne peut pas démarrer : on s'arrête ici
# plutôt que d'annoncer « Terminé » à tort.
ABSENT=()
for c in i3 polybar picom kitty rofi; do
    command -v "$c" >/dev/null || ABSENT+=("$c")
done
if [ "${#ABSENT[@]}" -gt 0 ] || [ ! -f /usr/share/xsessions/i3.desktop ]; then
    warn "Installation interrompue. Programmes absents : ${ABSENT[*]:-aucun} (session i3 : $([ -f /usr/share/xsessions/i3.desktop ] && echo ok || echo absente))"
    warn "Corrige l'erreur apt affichée plus haut (connexion, verrou, dépôts), puis relance ./install.sh"
    exit 1
fi

# Luminosité sans sudo (brightnessctl) : il faut être dans le groupe video.
if ! id -nG | grep -qw video; then
    sudo usermod -aG video "$USER" && warn "Ajouté au groupe video : la luminosité au clavier marchera après ta prochaine connexion."
fi

# ── 2. Police Nerd Font (icônes de la barre) ─────────────────
FONT_DIR="$HOME/.local/share/fonts/JetBrainsMonoNerd"
if fc-list | grep -qi "JetBrainsMono Nerd Font"; then
    say "JetBrainsMono Nerd Font déjà présente"
else
    say "Téléchargement de JetBrainsMono Nerd Font"
    tmp="$(mktemp -d)"
    if curl -fL -o "$tmp/font.zip" \
        https://github.com/ryanoasis/nerd-fonts/releases/latest/download/JetBrainsMono.zip; then
        mkdir -p "$FONT_DIR"
        unzip -oq "$tmp/font.zip" '*.ttf' -d "$FONT_DIR"
        fc-cache -f
    else
        warn "Téléchargement impossible : les icônes de la barre seront absentes."
    fi
    rm -rf "$tmp"
fi

# ── 3. Configs (avec sauvegarde de l'existant) ───────────────
say "Copie des configs dans $CONF"
mkdir -p "$CONF"
for d in i3 polybar picom kitty rofi dunst tmux zsh; do
    if [ -e "$CONF/$d" ]; then
        mkdir -p "$BACKUP"
        mv "$CONF/$d" "$BACKUP/$d"
    fi
    cp -r "$REPO/config/$d" "$CONF/$d"
done
[ -d "$BACKUP" ] && warn "Anciennes configs sauvegardées dans $BACKUP"

chmod +x "$CONF/i3/scripts/"*.sh "$CONF/polybar/launch.sh" "$CONF/picom/launch.sh" \
         "$CONF/polybar/scripts/"*.sh "$CONF/rofi/powermenu.sh" "$CONF/rofi/settings.sh"

# ── 4. Invite (zsh et bash) + style du terminal ───────────────────────────────
if [ ! -f "$HOME/.zshrc" ]; then
    cp "$CONF/zsh/zshrc" "$HOME/.zshrc"
else
    sed -i '/kali-prompt\.zsh/d' "$HOME/.zshrc"
    grep -q "zsh/prompt.zsh" "$HOME/.zshrc" \
        || printf '\nsource ~/.config/zsh/prompt.zsh\n' >> "$HOME/.zshrc"
fi
if [ -f "$HOME/.bashrc" ] && ! grep -q "zsh/prompt.bash" "$HOME/.bashrc"; then
    printf '\n[ -r ~/.config/zsh/prompt.bash ] && . ~/.config/zsh/prompt.bash\n' >> "$HOME/.bashrc"
fi
# Style du terminal : garde ton choix s'il existe, sinon "parrot".
"$CONF/i3/scripts/theme.sh" apply

# ── 5. Fond d'écran ──────────────────────────────────────────
mkdir -p "$HOME/Pictures/wallpapers"
cp -n "$REPO"/wallpapers/*.jpg "$HOME/Pictures/wallpapers/" 2>/dev/null

# ── 6. Machine virtuelle : presse-papiers partagé avec l'hôte ─
VIRT="$(systemd-detect-virt 2>/dev/null || true)"
HOST_STEP=""
case "$VIRT" in
    oracle)
        say "VirtualBox détecté : installation des outils invité"
        sudo DEBIAN_FRONTEND=noninteractive apt-get install -y virtualbox-guest-x11 \
            || warn "Paquet introuvable : menu Périphériques > Insérer l'image CD des Additions invité, puis lance VBoxLinuxAdditions.run"
        HOST_STEP="Dans la fenêtre VirtualBox : Périphériques > Presse-papiers partagé > Bidirectionnel"
        ;;
    vmware)
        say "VMware détecté : installation des outils invité"
        sudo DEBIAN_FRONTEND=noninteractive apt-get install -y open-vm-tools open-vm-tools-desktop \
            || warn "Installation de open-vm-tools-desktop impossible"
        HOST_STEP="Dans VMware : réglages de la VM > Options > Guest Isolation > Enable copy and paste"
        ;;
    kvm|qemu)
        say "QEMU/KVM détecté : installation de spice-vdagent"
        sudo DEBIAN_FRONTEND=noninteractive apt-get install -y spice-vdagent \
            || warn "Installation de spice-vdagent impossible"
        ;;
esac
# Lance l'agent tout de suite si une session graphique est ouverte.
[ -n "${DISPLAY:-}" ] && "$CONF/i3/scripts/vm-tools.sh" >/dev/null 2>&1

# ── 7. Session i3 déjà ouverte : recharge la config pour activer les
#       nouveaux raccourcis sans se déconnecter ─────────────────────────
if [ -n "${DISPLAY:-}" ] && command -v i3-msg >/dev/null && i3-msg -t get_version >/dev/null 2>&1; then
    i3-msg reload >/dev/null 2>&1 && say "Config i3 rechargée (nouveaux raccourcis actifs)"
    [ -x "$CONF/polybar/launch.sh" ] && "$CONF/polybar/launch.sh" >/dev/null 2>&1
fi

say "Terminé."
cat <<'EOT'

  1. Ajoute tes fonds d'écran dans ~/Pictures/wallpapers/
  2. Déconnecte-toi, puis choisis la session "i3" sur l'écran de connexion
  3. Super+Entrée = terminal   Super+d = lanceur   Super+Maj+q = fermer
     Super+p = menu Paramètres (son, réseau, écrans, apparence…)
     Super+w = fond suivant    Super+Maj+w = choisir un fond
     Super+t ou "theme parrot" / "theme kali" = style du terminal
  4. Pour utiliser zsh par défaut :  chsh -s "$(command -v zsh)"

EOT
if [ -n "$HOST_STEP" ]; then
    printf '  Copier-coller avec Windows :\n    - %s\n    - puis redémarre la machine virtuelle\n\n' "$HOST_STEP"
fi
