# Aide-mémoire i3-rice

*English version: [CHEATSHEET.en.md](CHEATSHEET.en.md).*

Toutes les commandes utiles, pour un clavier américain (QWERTY).
`Win` = touche logo Windows. « puis » = relâche avant d'appuyer sur la suivante.

## Sommaire

1. [Ouvrir et fermer](#1-ouvrir-et-fermer)
2. [Passer d'une fenêtre à l'autre](#2-passer-dune-fenêtre-à-lautre)
3. [Espaces de travail](#3-espaces-de-travail)
4. [Segmenter le terminal avec tmux](#4-segmenter-le-terminal-avec-tmux)
5. [Copier et coller](#5-copier-et-coller)
6. [Copier-coller entre Windows et la machine virtuelle](#6-copier-coller-entre-windows-et-la-machine-virtuelle)
7. [Fonds d'écran et style du terminal](#7-fonds-décran-et-style-du-terminal)
8. [Aller vite dans le shell](#8-aller-vite-dans-le-shell)
9. [Commandes de lab au quotidien](#9-commandes-de-lab-au-quotidien)
10. [Session, son, écran](#10-session-son-écran)
11. [Une disposition type](#11-une-disposition-type)

---

## 1. Ouvrir et fermer

| Tu veux…                              | Touches                                  |
|---------------------------------------|------------------------------------------|
| Nouveau terminal                      | `Win` + `enter`                          |
| Nouveau terminal avec tmux            | `Win` + `shift` + `enter`                |
| Ouvrir le navigateur                  | `Win` + `D`, tape `firefox`, `enter`     |
| Ouvrir Burp, Caido ou autre appli     | `Win` + `D`, tape le nom, `enter`        |
| Gestionnaire de fichiers              | `Win` + `N`                              |
| Fermer la fenêtre active              | `Win` + `shift` + `Q`                    |
| Capture d'écran                       | `prt scr`                                |

## 2. Passer d'une fenêtre à l'autre

| Tu veux…                              | Touches                                  |
|---------------------------------------|------------------------------------------|
| Aller à la fenêtre voisine            | `Win` + flèche (ou `H` `J` `K` `L`)      |
| Liste de toutes les fenêtres          | `Win` + `tab`, puis `enter`              |
| Déplacer la fenêtre                   | `Win` + `shift` + flèche                 |
| Plein écran (et retour)               | `Win` + `F`                              |
| Prochaine fenêtre à côté              | `Win` + `B`                              |
| Prochaine fenêtre en dessous          | `Win` + `V`                              |
| Fenêtres en onglets                   | `Win` + `shift` + `T`                    |
| Fenêtres empilées                     | `Win` + `S`                              |
| Revenir en côte à côte                | `Win` + `E`                              |
| Fenêtre flottante (et retour)         | `Win` + `shift` + `espace`               |
| Déplacer une fenêtre flottante        | `Win` + glisser à la souris              |
| Redimensionner                        | `Win` + `R`, flèches, puis `esc`         |

## 3. Espaces de travail

Une tâche par espace, et tu sautes de l'un à l'autre.

| Espace | Usage conseillé                 | Touches       |
|--------|---------------------------------|---------------|
| 1      | Terminaux (scan, exploitation)  | `Win` + `1`   |
| 2      | Navigateur                      | `Win` + `2`   |
| 3      | Burp ou Caido                   | `Win` + `3`   |
| 4      | Notes et fichiers               | `Win` + `4`   |
| 5      | VPN, listeners                  | `Win` + `5`   |

| Tu veux…                                  | Touches                              |
|-------------------------------------------|--------------------------------------|
| Envoyer la fenêtre active sur l'espace 2  | `Win` + `shift` + `2`                |
| Passer du terminal au navigateur          | `Win` + `2`, et `Win` + `1` pour revenir |

## 4. Segmenter le terminal avec tmux

Toujours `ctrl` + `B`, tu relâches, puis la touche.

| Tu veux…                                   | Après `ctrl` + `B`                    |
|--------------------------------------------|---------------------------------------|
| Couper côte à côte                         | `shift` + `5` (le `%`)                |
| Couper haut/bas                            | `shift` + `'` (le `"`, à gauche de `enter`) |
| Changer de panneau                         | flèche (ou clic souris)               |
| Agrandir un panneau, puis revenir          | `Z`                                   |
| Fermer le panneau                          | `X`, puis `Y`                         |
| Nouvel onglet                              | `C`                                   |
| Onglet suivant / précédent                 | `N` / `P`                             |
| Aller à l'onglet 2                         | `2`                                   |
| Renommer l'onglet (ex. « nmap »)           | `,`                                   |
| Liste des onglets et sessions              | `W`                                   |
| Remonter dans l'historique                 | `[`, flèches ou molette, `Q` pour sortir |
| Détacher (tout continue de tourner)        | `D`                                   |
| Recharger la config tmux                   | `R`                                   |

| Commande            | Effet                                  |
|---------------------|----------------------------------------|
| `tmux new -s htb`   | nouvelle session nommée « htb »        |
| `tmux ls`           | lister les sessions                    |
| `tmux a -t htb`     | revenir dans la session « htb »        |
| `tmux kill-session -t htb` | supprimer la session « htb »    |

Détacher est précieux : un scan long ou un listener continue même si tu
fermes la fenêtre du terminal.

## 5. Copier et coller

| Tu veux…                              | Touches                                   |
|---------------------------------------|-------------------------------------------|
| Copier dans le terminal               | sélectionne à la souris (copie automatique) ou `ctrl` + `shift` + `C` |
| Coller dans le terminal               | `ctrl` + `shift` + `V`                    |
| Copier / coller dans Firefox          | `ctrl` + `C` / `ctrl` + `V`               |
| Sélectionner du texte **dans tmux**   | maintiens `shift` pendant la sélection    |
| Coller la dernière sélection souris   | clic du milieu                            |

Dans un terminal, `ctrl` + `C` arrête la commande en cours et `ctrl` + `V`
ne colle pas : il faut toujours ajouter `shift`.

## 6. Copier-coller entre Windows et la machine virtuelle

Le presse-papiers partagé a besoin de trois choses : l'option activée dans
le logiciel de virtualisation, les outils invités installés dans Parrot, et
un petit programme lancé dans ta session. Sous i3, ce programme ne démarre
pas tout seul comme sous KDE. La config de ce dépôt le lance pour toi au
démarrage (`~/.config/i3/scripts/vm-tools.sh`), il reste donc les deux
premiers points.

### VirtualBox

| Étape | Où | Quoi faire |
|-------|----|------------|
| 1 | Fenêtre de la VM (Windows) | Menu `Périphériques` > `Presse-papiers partagé` > `Bidirectionnel` |
| 2 | Terminal Parrot | `sudo apt install virtualbox-guest-x11` |
| 2 bis | Si le paquet est introuvable | Menu `Périphériques` > `Insérer l'image CD des Additions invité`, puis `sudo sh /media/$USER/VBox*/VBoxLinuxAdditions.run` |
| 3 | Parrot | Redémarre la VM |
| 4 | Pour tester sans redémarrer i3 | `VBoxClient --clipboard` |

### VMware (Workstation / Player)

| Étape | Où | Quoi faire |
|-------|----|------------|
| 1 | Réglages de la VM (Windows) | `Options` > `Guest Isolation` > cocher `Enable copy and paste` |
| 2 | Terminal Parrot | `sudo apt install open-vm-tools open-vm-tools-desktop` |
| 3 | Parrot | Redémarre la VM |
| 4 | Pour tester sans redémarrer i3 | `vmware-user` |

### Utilisation

| Sens                | Copier                                   | Coller                                |
|---------------------|------------------------------------------|---------------------------------------|
| Windows → Parrot    | `ctrl` + `C` dans Windows                | `ctrl` + `shift` + `V` dans le terminal, `ctrl` + `V` dans Firefox |
| Parrot → Windows    | sélection souris ou `ctrl` + `shift` + `C` dans le terminal, `ctrl` + `C` dans Firefox | `ctrl` + `V` dans Windows |

### Si ça ne marche toujours pas

| Symptôme | Vérification |
|----------|--------------|
| Rien ne se colle | `pgrep -a VBoxClient` ou `pgrep -a vmtoolsd` doit afficher une ligne. Sinon relance `~/.config/i3/scripts/vm-tools.sh` |
| Ça marchait, puis plus | `pkill VBoxClient; VBoxClient --clipboard` (VirtualBox) ou `pkill -f vmware-user; vmware-user` (VMware) |
| Copie depuis tmux vide | Sélectionne en maintenant `shift`, sinon c'est tmux qui garde le texte pour lui |
| Un seul sens fonctionne | L'option n'est pas sur `Bidirectionnel` (VirtualBox) |
| Session Wayland (KDE) | Le presse-papiers partagé y est moins fiable ; la session i3 (X11) est celle prévue ici |

Solution de secours qui marche toujours : ouvre le texte dans le Firefox
de Parrot (un pastebin privé, ta messagerie, cette conversation) et copie
depuis là.

## 7. Fonds d'écran et style du terminal

| Tu veux…                              | Touches ou commande                       |
|---------------------------------------|-------------------------------------------|
| Fond suivant                          | `Win` + `W`                               |
| Menu des fonds avec miniatures        | `Win` + `shift` + `W`                     |
| Ajouter un fond                       | copie l'image dans `~/Pictures/wallpapers/` |
| Terminal moins opaque                 | `ctrl` + `shift` + `A`, puis `L`          |
| Terminal plus opaque                  | `ctrl` + `shift` + `A`, puis `M`          |
| Texte plus gros / plus petit          | `ctrl` + `shift` + `=` / `-`              |

### Changer la couleur du terminal

Deux styles sont fournis. Au premier lancement, c'est le vert (Parrot).

| Style    | Aspect                                         | Invite                              |
|----------|------------------------------------------------|-------------------------------------|
| `parrot` | fond noir, texte **vert**                      | `┌─[user@machine]─[~]` / `└──╼ $`   |
| `kali`   | fond bleu nuit, texte **clair** (celui du début) | `┌──(user㉿machine)-[~]` / `└─$`  |

| Tu veux…                                   | Touches ou commande              |
|--------------------------------------------|----------------------------------|
| Passer du vert au bleu nuit (et inversement) | `Win` + `T`                    |
| Passer au bleu nuit du début               | tape `theme kali` puis `enter`   |
| Revenir au vert                            | tape `theme parrot` puis `enter` |
| Voir le style actuel                       | tape `theme`                     |

Les couleurs changent tout de suite dans tous les terminaux ouverts.
L'invite change à la commande suivante : appuie une fois sur `enter`.
Le choix est gardé après un redémarrage.

Pour modifier les couleurs elles-mêmes, édite
`~/.config/kitty/themes/parrot.conf` ou `kali.conf`, puis relance
`theme parrot` ou `theme kali` pour appliquer.

## 8. Aller vite dans le shell

| Touches ou commande          | Effet                                        |
|------------------------------|----------------------------------------------|
| `tab`                        | compléter une commande ou un chemin          |
| `ctrl` + `R`                 | rechercher dans l'historique des commandes   |
| flèche haut                  | commande précédente                          |
| `sudo !!`                    | relancer la dernière commande avec sudo      |
| `ctrl` + `C`                 | arrêter la commande en cours                 |
| `ctrl` + `Z`, puis `fg`      | mettre en pause, puis reprendre              |
| `ctrl` + `A` / `ctrl` + `E`  | début / fin de ligne                         |
| `ctrl` + `W`                 | effacer le mot précédent                     |
| `ctrl` + `U`                 | effacer toute la ligne                       |
| `ctrl` + `L`                 | effacer l'écran                              |
| `ctrl` + `D`                 | fermer le shell                              |
| `cd -`                       | revenir au dossier précédent                 |
| `commande \| tee scan.txt`   | afficher et enregistrer la sortie            |
| `commande \| less`           | lire une longue sortie (`Q` pour quitter)    |
| `history \| grep nmap`       | retrouver une ancienne commande              |

## 9. Commandes de lab au quotidien

| Commande                                         | À quoi ça sert                                    |
|--------------------------------------------------|---------------------------------------------------|
| `sudo openvpn lab.ovpn`                          | se connecter au VPN du lab (l'IP apparaît dans la barre) |
| `ip -br a`                                       | voir tes adresses IP, dont `tun0`                 |
| `ping -c 3 IP`                                   | vérifier que la cible répond                      |
| `mkdir -p ~/labs/nom/{scans,loot,exploits}`      | créer un dossier propre par machine               |
| `echo "IP nom.htb" \| sudo tee -a /etc/hosts`    | associer un nom de domaine à la cible             |
| `nmap -sC -sV -oN scans/nmap.txt IP`             | scan de services, résultat enregistré             |
| `nmap -p- --min-rate 2000 -oN scans/ports.txt IP`| tous les ports TCP                                |
| `ffuf -u http://IP/FUZZ -w liste.txt`            | énumération de chemins web                        |
| `curl -i http://IP/`                             | voir la réponse et les en-têtes HTTP              |
| `python3 -m http.server 8000`                    | partager le dossier courant en HTTP               |
| `nc -lvnp 4444`                                  | ouvrir un listener                                |
| `grep -ri "mot" .`                               | chercher un mot dans tous les fichiers            |
| `find / -name "fichier" 2>/dev/null`             | retrouver un fichier                              |
| `nmtui`                                          | gérer le Wi-Fi                                    |

N'utilise ces outils que sur des cibles autorisées : labs, CTF, ou
systèmes pour lesquels tu as un accord écrit.

## 10. Session, son, écran

| Tu veux…                        | Touches                                  |
|---------------------------------|------------------------------------------|
| Menu Paramètres (son, réseau, écrans, apparence…) | `Win` + `P`            |
| Verrouiller                     | `Win` + `X`                              |
| Menu éteindre / déconnexion     | `Win` + `esc`                            |
| Recharger la config i3          | `Win` + `shift` + `C`                    |
| Redémarrer i3 (sans tout fermer)| `Win` + `shift` + `R`                    |
| Volume + / - / muet             | `Win` + `=` / `Win` + `-` / `Win` + `M`  |
| Volume (touches multimédia)     | touches avec icône haut-parleur : `f1` `f2` `f3` sur ThinkPad, `f5`-`f7` sur d'autres (avec `fn` si besoin) ; souvent capturées par l'hôte en VM |
| Volume à la souris              | molette sur la pilule son de la barre, clic pour couper/rétablir |
| Luminosité                      | touches avec icône soleil : `f5` `f6` sur ThinkPad (avec `fn` si besoin), ou `Win` + `shift` + `-` / `Win` + `shift` + `=` |

Si les lettres tapées ne correspondent pas aux touches : `setxkbmap us`.

## 11. Une disposition type

1. `Win` + `shift` + `enter` sur l'espace 1 : un terminal tmux.
2. `ctrl` + `B` puis `%` : VPN à gauche, travail à droite.
3. `ctrl` + `B` puis `C` : un onglet par outil, renommés avec `,`.
4. `Win` + `2`, `Win` + `D`, `firefox` : le navigateur sur l'espace 2.
5. `Win` + `1` / `Win` + `2` pour alterner.
