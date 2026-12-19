# i3-rice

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

```bash
git clone https://github.com/AgoTr00t/i3-rice.git
cd i3-rice
./install.sh
```

Le script installe les paquets avec apt, télécharge la police, sauvegarde
tes configs existantes dans `~/.config-backup-DATE`, puis copie celles du
dépôt. Ton bureau actuel (KDE, MATE…) n'est pas touché.

Ensuite, déconnecte-toi et choisis la session **i3** sur l'écran de
connexion. Pour zsh par défaut : `chsh -s "$(command -v zsh)"`.

## Fonds d'écran

Six fonds sont fournis et copiés dans `~/Pictures/wallpapers/`. Ajoute les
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
