# i3-rice

*Version française : [README.md](README.md).*

An i3 desktop for **Parrot OS**, Kali or Debian: pill-style bar, blurred
transparent terminal, tmux, switchable wallpapers and two terminal styles
(Parrot or Kali).

![preview](screenshots/preview.png)

| Role            | Tool                                    |
|-----------------|-----------------------------------------|
| Windows         | i3 (built-in gaps, >= 4.22)             |
| Bar             | Polybar (>= 3.6)                        |
| Compositor      | picom (transparency, blur, rounded)     |
| Terminal        | kitty + tmux                            |
| Launcher        | rofi                                    |
| Notifications   | dunst                                   |
| Shell           | zsh or bash, Parrot or Kali prompt      |
| Font            | JetBrainsMono Nerd Font                 |

## Installation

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
| `Super+p`                   | Settings menu                        |
| `Super+Esc`                 | session menu                         |
| `Super+Shift+q`             | close window                         |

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

## Wallpapers

44 wallpapers ship with the repo and are copied to `~/Pictures/wallpapers/`.
Drop your own in the same folder (jpg, png, webp).

![bundled wallpapers](screenshots/fonds.jpg)

| Keys              | Action                       |
|-------------------|------------------------------|
| `Super+w`         | next wallpaper               |
| `Super+Shift+w`   | picker with thumbnails       |

The last wallpaper you picked is restored at startup.

## Terminal style

```
theme parrot        ┌─[user@machine]─[~/folder]
                    └──╼ $                          black background, green text

theme kali          ┌──(user㉿machine)-[~/folder]
                    └─$                             dark blue background, light text
```

`theme toggle` or `Super+t` switches between the two. Open terminals change
colours right away, the prompt changes at the next command. User, host and
folder are those of your session.

## Transparency

- Opacity: `background_opacity` in `kitty/kitty.conf` (0.60 by default).
  On the fly: `Ctrl+Shift+A` then `M` (more opaque) or `L` (less opaque).
- Blur: `blur-strength` in `picom/picom.conf`, or `blur-method = "none";`
  for a sharp image behind the text.

## Shortcuts

The full cheat sheet (i3, tmux, shell, copy and paste with a virtual
machine) is in [CHEATSHEET.en.md](CHEATSHEET.en.md).

`Super` = Windows key.

| Keys                     | Action                          |
|--------------------------|---------------------------------|
| `Super+Enter`            | terminal                        |
| `Super+Shift+Enter`      | terminal inside tmux            |
| `Super+d`                | application launcher            |
| `Super+Tab`              | window list                     |
| `Super+Shift+q`          | close window                    |
| `Super+1…9`              | workspace (AZERTY friendly)     |
| `Super+Shift+1…9`        | send window to workspace        |
| `Super+h/j/k/l`, arrows  | focus window                    |
| `Super+Shift+h/j/k/l`    | move window                     |
| `Super+b` / `Super+v`    | split horizontal / vertical     |
| `Super+f`                | fullscreen                      |
| `Super+s` / `Super+Shift+t` / `Super+e` | stacked / tabbed / split |
| `Super+Shift+Space`      | floating window                 |
| `Super+r`                | resize mode                     |
| `Super+x`                | lock                            |
| `Super+p`                | Settings menu                   |
| `Super+=` / `Super+-` / `Super+m` | volume up / down / mute  |
| `Super+Shift+=` / `Super+Shift+-` | brightness up / down     |
| `Super+Esc`              | session menu                    |
| `Print Screen`           | screenshot (flameshot)          |
| `Super+Shift+c` / `+r`   | reload / restart i3             |

## Settings

There is no control centre under i3: one small tool per setting. The
**`Super+p`** menu gathers them (sound, network, screens, looks, keyboard,
wallpaper, terminal style, effects, session).

| Setting                      | Tool / keys                                      |
|------------------------------|--------------------------------------------------|
| Sound (volume, output, mic)  | `pavucontrol` (`Super+d`, type `pavucontrol`), scroll on the sound pill |
| Wi-Fi / network              | click the network pill, or `nmtui`               |
| Screens, resolution          | `arandr`                                         |
| GTK theme, icons, fonts      | `lxappearance`                                   |
| Keyboard layout              | `setxkbmap us` / `setxkbmap fr`                  |
| Power off, reboot            | `Super+Esc`                                      |

## Customise

- **Colours**: `#7ec46b` (accent) and `#1a1e29` (pills) appear in every
  file; a `sed -i 's/#7ec46b/#NEWCOLOUR/g'` over `config/` is enough.
- **Terminal colours**: `kitty/themes/parrot.conf` and `kali.conf`.
- **Bar modules**: the `modules-right` line in `polybar/config.ini`.
  The VPN module only shows up when a `tun*` or `wg*` interface is up.
- **Wi-Fi**: click the Wi-Fi pill, or run `nmtui` in a terminal.

## Troubleshooting

- **Copy and paste with the host in a virtual machine**: see section 6 of
  [CHEATSHEET.en.md](CHEATSHEET.en.md).
- **Opaque terminal**: picom is not running. Read `/tmp/picom.log`, then
  relaunch `~/.config/picom/launch.sh`.
- **Flickering screen, sluggish machine / VM**: the launcher switches to a
  light mode by itself (xrender, no blur) when it detects software rendering.
  To force it: `~/.config/picom/launch.sh leger`, back with `... complet` or `... auto`.
- **Squares instead of icons**: the Nerd Font is missing; rerun
  `./install.sh` or check `fc-list | grep "Nerd Font"`.
- **No bar**: read `/tmp/polybar-*.log`.
- **No i3 session at login**: `sudo apt install i3-wm xserver-xorg`.
- **`install.sh` stops with "Installation interrompue"**: apt could not install
  the packages (no network, lock held by an automatic update, broken repos).
  Read the error printed above it, fix it, rerun.

## License

The code and configs in this repo are released under the [MIT](LICENSE)
license: copy, change and reuse them freely, keeping the author notice.

The wallpapers in `wallpapers/` are **not** covered by this license. They
belong to their respective authors; several come from the backgrounds shipped
with Parrot OS. They are bundled for convenience. If you made one of them and
want it removed, open an issue.
