# i3-rice cheat sheet

*Version française : [CHEATSHEET.md](CHEATSHEET.md).*

Every useful command, for a US (QWERTY) keyboard.
`Win` = Windows logo key. "then" = release before pressing the next key.

## Contents

1. [Open and close](#1-open-and-close)
2. [Move between windows](#2-move-between-windows)
3. [Workspaces](#3-workspaces)
4. [Split the terminal with tmux](#4-split-the-terminal-with-tmux)
5. [Copy and paste](#5-copy-and-paste)
6. [Copy and paste between Windows and the virtual machine](#6-copy-and-paste-between-windows-and-the-virtual-machine)
7. [Wallpapers and terminal style](#7-wallpapers-and-terminal-style)
8. [Move fast in the shell](#8-move-fast-in-the-shell)
9. [Everyday lab commands](#9-everyday-lab-commands)
10. [Session, sound, screen](#10-session-sound-screen)
11. [A typical layout](#11-a-typical-layout)

---

## 1. Open and close

| You want to…                          | Keys                                     |
|---------------------------------------|------------------------------------------|
| New terminal                          | `Win` + `enter`                          |
| New terminal with tmux                | `Win` + `shift` + `enter`                |
| Open the browser                      | `Win` + `D`, type `firefox`, `enter`     |
| Open Burp, Caido or another app       | `Win` + `D`, type its name, `enter`      |
| File manager                          | `Win` + `N`                              |
| Close the active window               | `Win` + `shift` + `Q`                    |
| Screenshot                            | `prt scr`                                |

## 2. Move between windows

| You want to…                          | Keys                                     |
|---------------------------------------|------------------------------------------|
| Go to the neighbouring window         | `Win` + arrow (or `H` `J` `K` `L`)       |
| List every window                     | `Win` + `tab`, then `enter`              |
| Move the window                       | `Win` + `shift` + arrow                  |
| Fullscreen (and back)                 | `Win` + `F`                              |
| Next window opens beside              | `Win` + `B`                              |
| Next window opens below               | `Win` + `V`                              |
| Tabbed windows                        | `Win` + `shift` + `T`                    |
| Stacked windows                       | `Win` + `S`                              |
| Back to side by side                  | `Win` + `E`                              |
| Floating window (and back)            | `Win` + `shift` + `space`                |
| Move a floating window                | `Win` + drag with the mouse              |
| Resize                                | `Win` + `R`, arrows, then `esc`          |

## 3. Workspaces

One task per workspace, and you jump between them.

| Workspace | Suggested use                   | Keys          |
|-----------|---------------------------------|---------------|
| 1         | Terminals (scanning, exploitation) | `Win` + `1` |
| 2         | Browser                         | `Win` + `2`   |
| 3         | Burp or Caido                   | `Win` + `3`   |
| 4         | Notes and files                 | `Win` + `4`   |
| 5         | VPN, listeners                  | `Win` + `5`   |

| You want to…                              | Keys                                 |
|-------------------------------------------|--------------------------------------|
| Send the active window to workspace 2     | `Win` + `shift` + `2`                |
| Switch from terminal to browser           | `Win` + `2`, and `Win` + `1` to come back |

## 4. Split the terminal with tmux

Always `ctrl` + `B`, release, then the key.

| You want to…                               | After `ctrl` + `B`                    |
|--------------------------------------------|---------------------------------------|
| Split side by side                         | `shift` + `5` (the `%`)               |
| Split top/bottom                           | `shift` + `'` (the `"`, left of `enter`) |
| Switch pane                                | arrow (or mouse click)                |
| Zoom a pane, then back                     | `Z`                                   |
| Close the pane                             | `X`, then `Y`                         |
| New tab (window)                           | `C`                                   |
| Next / previous tab                        | `N` / `P`                             |
| Go to tab 2                                | `2`                                   |
| Rename the tab (e.g. "nmap")               | `,`                                   |
| List tabs and sessions                     | `W`                                   |
| Scroll back through history                | `[`, arrows or wheel, `Q` to leave    |
| Detach (everything keeps running)          | `D`                                   |
| Reload the tmux config                     | `R`                                   |

| Command             | Effect                                 |
|---------------------|----------------------------------------|
| `tmux new -s htb`   | new session named "htb"                |
| `tmux ls`           | list sessions                          |
| `tmux a -t htb`     | go back into session "htb"             |
| `tmux kill-session -t htb` | delete session "htb"            |

Detaching is precious: a long scan or a listener keeps running even if you
close the terminal window.

## 5. Copy and paste

| You want to…                          | Keys                                      |
|---------------------------------------|-------------------------------------------|
| Copy in the terminal                  | select with the mouse (copies automatically) or `ctrl` + `shift` + `C` |
| Paste in the terminal                 | `ctrl` + `shift` + `V`                    |
| Copy / paste in Firefox               | `ctrl` + `C` / `ctrl` + `V`               |
| Select text **inside tmux**           | hold `shift` while selecting              |
| Paste the last mouse selection        | middle click                              |

In a terminal, `ctrl` + `C` stops the running command and `ctrl` + `V` does
not paste: always add `shift`.

## 6. Copy and paste between Windows and the virtual machine

The shared clipboard needs three things: the option enabled in the
virtualisation software, the guest tools installed in Parrot, and a small
program running in your session. Under i3 that program does not start by
itself the way it does under KDE. This repo's config starts it for you at
login (`~/.config/i3/scripts/vm-tools.sh`), so only the first two points
remain.

### VirtualBox

| Step | Where | What to do |
|------|-------|------------|
| 1 | VM window (Windows) | `Devices` menu > `Shared Clipboard` > `Bidirectional` |
| 2 | Parrot terminal | `sudo apt install virtualbox-guest-x11` |
| 2b | If the package is missing | `Devices` menu > `Insert Guest Additions CD image`, then `sudo sh /media/$USER/VBox*/VBoxLinuxAdditions.run` |
| 3 | Parrot | Reboot the VM |
| 4 | To test without restarting i3 | `VBoxClient --clipboard` |

### VMware (Workstation / Player)

| Step | Where | What to do |
|------|-------|------------|
| 1 | VM settings (Windows) | `Options` > `Guest Isolation` > tick `Enable copy and paste` |
| 2 | Parrot terminal | `sudo apt install open-vm-tools open-vm-tools-desktop` |
| 3 | Parrot | Reboot the VM |
| 4 | To test without restarting i3 | `vmware-user` |

### Usage

| Direction           | Copy                                     | Paste                                 |
|---------------------|------------------------------------------|---------------------------------------|
| Windows → Parrot    | `ctrl` + `C` in Windows                  | `ctrl` + `shift` + `V` in the terminal, `ctrl` + `V` in Firefox |
| Parrot → Windows    | mouse selection or `ctrl` + `shift` + `C` in the terminal, `ctrl` + `C` in Firefox | `ctrl` + `V` in Windows |

### If it still does not work

| Symptom | Check |
|---------|-------|
| Nothing pastes | `pgrep -a VBoxClient` or `pgrep -a vmtoolsd` must print a line. Otherwise rerun `~/.config/i3/scripts/vm-tools.sh` |
| It worked, then stopped | `pkill VBoxClient; VBoxClient --clipboard` (VirtualBox) or `pkill -f vmware-user; vmware-user` (VMware) |
| Copy from tmux is empty | Select while holding `shift`, otherwise tmux keeps the text for itself |
| Only one direction works | The option is not set to `Bidirectional` (VirtualBox) |
| Wayland session (KDE) | The shared clipboard is less reliable there; the i3 (X11) session is the one meant here |

Fallback that always works: open the text in Parrot's Firefox (a private
pastebin, your mail, this conversation) and copy from there.

## 7. Wallpapers and terminal style

| You want to…                          | Keys or command                           |
|---------------------------------------|-------------------------------------------|
| Next wallpaper                        | `Win` + `W`                               |
| Wallpaper menu with thumbnails        | `Win` + `shift` + `W`                     |
| Add a wallpaper                       | copy the image into `~/Pictures/wallpapers/` |
| Less opaque terminal                  | `ctrl` + `shift` + `A`, then `L`          |
| More opaque terminal                  | `ctrl` + `shift` + `A`, then `M`          |
| Bigger / smaller text                 | `ctrl` + `shift` + `=` / `-`              |

### Change the terminal colours

Two styles ship with the repo. On first launch it is the green one (Parrot).

| Style    | Look                                           | Prompt                              |
|----------|------------------------------------------------|-------------------------------------|
| `parrot` | black background, **green** text               | `┌─[user@machine]─[~]` / `└──╼ $`   |
| `kali`   | dark blue background, **light** text (the original one) | `┌──(user㉿machine)-[~]` / `└─$` |

| You want to…                               | Keys or command                  |
|--------------------------------------------|----------------------------------|
| Switch green ↔ dark blue                   | `Win` + `T`                      |
| Go to the original dark blue               | type `theme kali` then `enter`   |
| Back to green                              | type `theme parrot` then `enter` |
| See the current style                      | type `theme`                     |

Colours change right away in every open terminal. The prompt changes at the
next command: press `enter` once. The choice survives a reboot.

To edit the colours themselves, change
`~/.config/kitty/themes/parrot.conf` or `kali.conf`, then run
`theme parrot` or `theme kali` to apply.

## 8. Move fast in the shell

| Keys or command              | Effect                                       |
|------------------------------|----------------------------------------------|
| `tab`                        | complete a command or a path                 |
| `ctrl` + `R`                 | search the command history                   |
| up arrow                     | previous command                             |
| `sudo !!`                    | rerun the last command with sudo             |
| `ctrl` + `C`                 | stop the running command                     |
| `ctrl` + `Z`, then `fg`      | pause, then resume                           |
| `ctrl` + `A` / `ctrl` + `E`  | start / end of line                          |
| `ctrl` + `W`                 | delete the previous word                     |
| `ctrl` + `U`                 | delete the whole line                        |
| `ctrl` + `L`                 | clear the screen                             |
| `ctrl` + `D`                 | close the shell                              |
| `cd -`                       | back to the previous folder                  |
| `command \| tee scan.txt`    | show and save the output                     |
| `command \| less`            | read a long output (`Q` to quit)             |
| `history \| grep nmap`       | find an old command                          |

## 9. Everyday lab commands

| Command                                          | What it is for                                    |
|--------------------------------------------------|---------------------------------------------------|
| `sudo openvpn lab.ovpn`                          | connect to the lab VPN (the IP shows up in the bar) |
| `ip -br a`                                       | see your IP addresses, including `tun0`           |
| `ping -c 3 IP`                                   | check that the target answers                     |
| `mkdir -p ~/labs/name/{scans,loot,exploits}`     | a clean folder per machine                        |
| `echo "IP name.htb" \| sudo tee -a /etc/hosts`   | map a hostname to the target                      |
| `nmap -sC -sV -oN scans/nmap.txt IP`             | service scan, result saved                        |
| `nmap -p- --min-rate 2000 -oN scans/ports.txt IP`| every TCP port                                    |
| `ffuf -u http://IP/FUZZ -w list.txt`             | web path enumeration                              |
| `curl -i http://IP/`                             | see the HTTP response and headers                 |
| `python3 -m http.server 8000`                    | share the current folder over HTTP                |
| `nc -lvnp 4444`                                  | open a listener                                   |
| `grep -ri "word" .`                              | search a word in every file                       |
| `find / -name "file" 2>/dev/null`                | find a file                                       |
| `nmtui`                                          | manage Wi-Fi                                      |

Only use these tools on targets you are allowed to test: labs, CTFs, or
systems you have written permission for.

## 10. Session, sound, screen

| You want to…                    | Keys                                     |
|---------------------------------|------------------------------------------|
| Settings menu (sound, network, screens, looks…) | `Win` + `P`              |
| Lock                            | `Win` + `X`                              |
| Power off / log out menu        | `Win` + `esc`                            |
| Reload the i3 config            | `Win` + `shift` + `C`                    |
| Restart i3 (keeps windows open) | `Win` + `shift` + `R`                    |
| Volume up / down / mute         | `Win` + `=` / `Win` + `-` / `Win` + `M`  |
| Volume (media keys)             | keys with a speaker icon: `f1` `f2` `f3` on ThinkPads, `f5`-`f7` on others (with `fn` if needed); often grabbed by the host in a VM |
| Volume with the mouse           | scroll on the bar's sound pill, click to mute/unmute |
| Brightness                      | keys with a sun icon: `f5` `f6` on ThinkPads (with `fn` if needed), or `Win` + `shift` + `-` / `Win` + `shift` + `=` |

If the letters you type do not match the keys: `setxkbmap us`.

## 11. A typical layout

1. `Win` + `shift` + `enter` on workspace 1: a tmux terminal.
2. `ctrl` + `B` then `%`: VPN on the left, work on the right.
3. `ctrl` + `B` then `C`: one tab per tool, renamed with `,`.
4. `Win` + `2`, `Win` + `D`, `firefox`: the browser on workspace 2.
5. `Win` + `1` / `Win` + `2` to switch back and forth.
