# i3-rice

*English speakers: see [Installation (English)](#installation-english).*

Bureau i3 pour **Parrot OS**, Kali ou Debian : barre à pilules, terminal
transparent avec flou, tmux, fonds d'écran interchangeables et deux styles
de terminal (Parrot ou Kali).

![aperçu](screenshots/apercu.png)

| Rôle            | Outil                                  |
|-----------------|----------------------------------------|
| Fenêtres        | i3 (gaps intégrés, >= 4.22)            |
| Barre           | Polybar (>= 3.6)                       |
| Compositeur     | picom (transparence, flou, arrondis)   |
| Terminal        | kitty + tmux                           |
| Lanceur         | rofi                                   |
| Notifications   | dunst                                  |
| Shell           | zsh ou bash, invite Parrot ou Kali     |
| Police          | JetBrainsMono Nerd Font                |

## Installation

Prévu pour Parrot OS, Kali et Debian 12 ou plus récent. Compte environ cinq minutes
avec une connexion correcte (la police Nerd Font pèse une centaine de Mo).

### 1. Récupérer le dépôt et lancer le script

```bash
sudo apt install -y git
git clone https://github.com/AgoTr00t/i3-rice.git
cd i3-rice
./install.sh
```

Le script demande ton mot de passe sudo une fois, puis fait tout seul :

1. installe les paquets avec apt : i3, polybar, picom, kitty, tmux, rofi,
   dunst, feh, zsh, flameshot, thunar, imagemagick, outils réseau et son ;
2. télécharge JetBrainsMono Nerd Font dans `~/.local/share/fonts` (icônes
   de la barre) ;
3. sauvegarde tes configs existantes dans `~/.config-backup-DATE`, puis
   copie celles du dépôt dans `~/.config` ;
4. branche l'invite Parrot ou Kali dans ton `.zshrc` et ton `.bashrc`,
   sans écraser le reste ;
5. copie les 44 fonds dans `~/Pictures/wallpapers/` ;
6. détecte VirtualBox, VMware ou QEMU/KVM et installe les outils invité
   pour le presse-papiers partagé avec l'hôte.

Ton bureau actuel (MATE, KDE, XFCE…) n'est pas touché : i3 s'ajoute à côté
et tu peux revenir à l'ancien à tout moment depuis l'écran de connexion.

### 2. Ouvrir la session i3

Déconnecte-toi. Sur l'écran de connexion, clique sur l'icône de session
(engrenage ou petit menu, selon l'écran) et choisis **i3**, puis connecte-toi.

Pour avoir zsh par défaut (l'invite Parrot/Kali marche aussi en bash) :

```bash
chsh -s "$(command -v zsh)"
```

### 3. Premiers pas

`Super` = touche Windows.

| Touches                     | Action                               |
|-----------------------------|--------------------------------------|
| `Super+Entrée`              | terminal kitty                       |
| `Super+Maj+Entrée`          | terminal dans tmux                   |
| `Super+d`                   | lanceur d'applications               |
| `Super+w` / `Super+Maj+w`   | fond suivant / menu avec miniatures  |
| `Super+t` ou `theme toggle` | bascule style Parrot / Kali          |
| `Super+x`                   | verrouiller (fond flouté)            |
| `Super+Échap`               | menu session                         |
| `Super+Maj+q`               | fermer la fenêtre                    |

Tous les raccourcis i3, tmux et shell sont dans [CHEATSHEET.md](CHEATSHEET.md).

### Mettre à jour

```bash
cd i3-rice
git pull
./install.sh
```

Le script resauvegarde tes configs avant de les remplacer. Si tu as modifié
des fichiers dans `~/.config`, récupère-les dans `~/.config-backup-DATE`.

### Désinstaller

Choisis ton ancien bureau sur l'écran de connexion, puis :

```bash
rm -rf ~/.config/{i3,polybar,picom,kitty,rofi,dunst,tmux,zsh}
cp -r ~/.config-backup-DATE/* ~/.config/   # si tu veux retrouver tes anciennes configs
```

Retire aussi la ligne `source ~/.config/zsh/prompt.zsh` de `~/.zshrc` et
`prompt.bash` de `~/.bashrc`.

## Installation (English)

Meant for Parrot OS, Kali and Debian 12 or newer. Allow about five minutes
on a decent connection (the Nerd Font download is around 100 MB).

### 1. Clone the repo and run the script

```bash
sudo apt install -y git
git clone https://github.com/AgoTr00t/i3-rice.git
cd i3-rice
./install.sh
```

The script asks for your sudo password once, then does everything itself:

1. installs the packages with apt: i3, polybar, picom, kitty, tmux, rofi,
   dunst, feh, zsh, flameshot, thunar, imagemagick, network and audio tools;
2. downloads JetBrainsMono Nerd Font into `~/.local/share/fonts` (bar icons);
3. backs up your existing configs to `~/.config-backup-DATE`, then copies
   the ones from the repo into `~/.config`;
4. hooks the Parrot or Kali prompt into your `.zshrc` and `.bashrc` without
   overwriting the rest;
5. copies the 44 wallpapers to `~/Pictures/wallpapers/`;
6. detects VirtualBox, VMware or QEMU/KVM and installs the guest tools for a
   shared clipboard with the host.

Your current desktop (MATE, KDE, XFCE…) is left alone: i3 is added next to
it and you can switch back at any time from the login screen.

### 2. Log into the i3 session

Log out. On the login screen, click the session icon (a gear or a small
menu, depending on the greeter), pick **i3**, then log in.

To make zsh your default shell (the Parrot/Kali prompt also works in bash):

```bash
chsh -s "$(command -v zsh)"
```

### 3. First steps

`Super` = Windows key.

| Keys                        | Action                               |
|-----------------------------|--------------------------------------|
| `Super+Enter`               | kitty terminal                       |
| `Super+Shift+Enter`         | terminal inside tmux                 |
| `Super+d`                   | application launcher                 |
| `Super+w` / `Super+Shift+w` | next wallpaper / picker with thumbs  |
| `Super+t` or `theme toggle` | switch Parrot / Kali style           |
| `Super+x`                   | lock screen (blurred wallpaper)      |
| `Super+Esc`                 | session menu                         |
| `Super+Shift+q`             | close window                         |

Every i3, tmux and shell shortcut is listed in [CHEATSHEET.md](CHEATSHEET.md)
(in French).

### Update

```bash
cd i3-rice
git pull
./install.sh
```

The script backs up your configs again before replacing them. If you edited
files under `~/.config`, grab them back from `~/.config-backup-DATE`.

### Uninstall

Pick your previous desktop on the login screen, then:

```bash
rm -rf ~/.config/{i3,polybar,picom,kitty,rofi,dunst,tmux,zsh}
cp -r ~/.config-backup-DATE/* ~/.config/   # if you want your old configs back
```

Also remove the `source ~/.config/zsh/prompt.zsh` line from `~/.zshrc` and
the `prompt.bash` line from `~/.bashrc`.

## Fonds d'écran

44 fonds sont fournis et copiés dans `~/Pictures/wallpapers/`. Ajoute les
tiens dans ce même dossier (jpg, png, webp).

![fonds fournis](screenshots/fonds.jpg)

| Touches         | Action                          |
|-----------------|---------------------------------|
| `Super+w`       | fond suivant                    |
| `Super+Maj+w`   | menu avec miniatures            |

Le dernier fond choisi est remis au démarrage.

## Style du terminal

```
theme parrot        ┌─[user@machine]─[~/dossier]
                    └──╼ $                          fond noir, texte vert

theme kali          ┌──(user㉿machine)-[~/dossier]
                    └─$                             fond bleu nuit, texte clair
```

`theme toggle` ou `Super+t` bascule de l'un à l'autre. Les terminaux
ouverts changent de couleurs tout de suite, l'invite à la commande
suivante. L'utilisateur, la machine et le dossier sont ceux de ta session.

## Transparence

- Opacité : `background_opacity` dans `kitty/kitty.conf` (0.60 par défaut).
  À la volée : `Ctrl+Maj+A` puis `M` (plus opaque) ou `L` (moins opaque).
- Flou : `blur-strength` dans `picom/picom.conf`, ou `blur-method = "none";`
  pour une image nette derrière le texte.

## Raccourcis

L'aide-mémoire complet (i3, tmux, shell, copier-coller avec une machine
virtuelle) est dans [CHEATSHEET.md](CHEATSHEET.md).

`Super` = touche Windows.

| Touches                 | Action                         |
|-------------------------|--------------------------------|
| `Super+Entrée`          | terminal                       |
| `Super+Maj+Entrée`      | terminal dans tmux             |
| `Super+d`               | lanceur d'applications         |
| `Super+Tab`             | liste des fenêtres             |
| `Super+Maj+q`           | fermer la fenêtre              |
| `Super+1…9`             | espace de travail (AZERTY ok)  |
| `Super+Maj+1…9`         | envoyer la fenêtre             |
| `Super+h/j/k/l`, flèches| changer de fenêtre             |
| `Super+Maj+h/j/k/l`     | déplacer la fenêtre            |
| `Super+b` / `Super+v`   | diviser horizontal / vertical  |
| `Super+f`               | plein écran                    |
| `Super+s` / `Super+Maj+t` / `Super+e` | empilé / onglets / divisé |
| `Super+Maj+Espace`      | fenêtre flottante              |
| `Super+r`               | mode redimensionnement         |
| `Super+x`               | verrouiller                    |
| `Super+Échap`           | menu session                   |
| `Impr écran`            | capture (flameshot)            |
| `Super+Maj+c` / `+r`    | recharger / redémarrer i3      |

## Personnaliser

- **Couleurs** : `#7ec46b` (accent) et `#1a1e29` (pilules) reviennent dans
  chaque fichier ; un `sed -i 's/#7ec46b/#NOUVELLE/g'` sur `config/` suffit.
- **Couleurs du terminal** : `kitty/themes/parrot.conf` et `kali.conf`.
- **Modules de la barre** : ligne `modules-right` de `polybar/config.ini`.
  Le module VPN n'apparaît que si une interface `tun*` ou `wg*` est active.
- **Wi-Fi** : clic sur la pilule Wi-Fi, ou `nmtui` dans un terminal.

## Dépannage

- **Copier-coller avec l'hôte en machine virtuelle** : voir la section 6
  de [CHEATSHEET.md](CHEATSHEET.md).
- **Terminal opaque** : picom ne tourne pas. Lis `/tmp/picom.log`, puis
  relance `~/.config/picom/launch.sh`.
- **Écran qui scintille / VM** : dans `picom/picom.conf`, remplace
  `backend = "glx"` par `"xrender"` (plus de flou, transparence conservée).
- **Carrés à la place des icônes** : la police Nerd Font manque ; relance
  `./install.sh` ou vérifie `fc-list | grep "Nerd Font"`.
- **Barre absente** : lis `/tmp/polybar-*.log`.
- **Pas de session i3 à la connexion** : `sudo apt install i3-wm xserver-xorg`.
