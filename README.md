# i3 Config: i3wm Dotfiles for Ubuntu with Multi-Monitor Support

[![CI](https://github.com/cdrrazan/i3/actions/workflows/ci.yml/badge.svg)](https://github.com/cdrrazan/i3/actions/workflows/ci.yml)
[![License: MIT](https://img.shields.io/badge/license-MIT-blue.svg)](LICENSE)

> My i3 window manager configuration (i3wm, i3blocks, i3lock and rofi) for Ubuntu, tuned for a multi-monitor setup.

These **i3wm dotfiles** turn a stock Ubuntu install into a keyboard-driven tiling
desktop. You get named workspaces with Font Awesome icons, apps assigned to their
own workspaces, an **i3blocks** status bar, a blurred multi-monitor **i3lock**
screen, a **rofi** window switcher and one-key workspace swapping between two
monitors. The setup was first written for Ubuntu 18.04.

## Table of contents

- [Features](#features)
- [Requirements](#requirements)
- [Installation](#installation)
- [Keybindings](#keybindings)
- [Workspaces](#workspaces)
- [Status bar](#status-bar)
- [Project structure](#project-structure)
- [Checking changes](#checking-changes)
- [Setup guide (step by step)](#setup-guide-step-by-step)
- [Contributing](#contributing)
- [Credits and third-party code](#credits-and-third-party-code)
- [License](#license)
- [Author](#author)

## Features

| | Feature | Where |
|---|---|---|
| 🗂️ | 10 named workspaces with Font Awesome icons | `config`, "workspace setup" |
| 📌 | Apps opened on fixed workspaces (terminal, browsers, IDEs, chat, files, PM tools, Spotify) | `config`, "assign class for workspace" |
| 🔎 | rofi window switcher in place of dmenu | `$mod+d` |
| 📊 | i3blocks bar: volume, disk, memory, network, Wi-Fi, CPU, load, battery, clock, now playing | `i3blocks.conf` |
| 🔒 | Blurred screenshot lock screen that centres the lock icon on every monitor | `i3lock-fancy-multimonitor/lock`, `$mod+Shift+x` |
| 🖥️ | Swap the visible workspaces of two monitors, or move one to the next output | `swap.sh` (`$mod+Shift+m`), `$mod+x` |
| 🔊 | Volume, brightness, media and touchpad hardware keys | `pactl`, `xbacklight`, `playerctl`, `touchpad.sh` |
| 📸 | Screenshots to `~/Pictures/i3/Screenshot/` | `scrot`, `$mod+Shift+s` |
| 🎨 | Wallpaper via feh, compositing via compton, 120 DPI | `config`, autostart lines |

## Requirements

The config calls these programs. On Ubuntu/Debian:

```bash
sudo apt-get install i3 i3-wm i3blocks i3lock i3status rofi compton feh scrot jq imagemagick \
  pulseaudio-utils xbacklight x11-xserver-utils network-manager-gnome diodon xserver-xorg-input-synaptics
```

| Package | Used for |
|---|---|
| `i3`, `i3-wm`, `i3blocks`, `i3lock` | Window manager, status bar, lock screen |
| `rofi` | Window switcher (`$mod+d`) |
| `compton` | Compositor, needed for rofi transparency (called `picom` on newer releases) |
| `feh` | Wallpaper |
| `scrot` | Screenshots, and the screenshot the lock screen blurs |
| `imagemagick` | Blurring and compositing the lock image (`convert`, `identify`) |
| `jq` | Parses `i3-msg` JSON in `swap.sh` |
| `pulseaudio-utils` | `pactl` volume keys |
| `xbacklight` | Brightness keys |
| `x11-xserver-utils` | `xrandr` (DPI and monitor geometry for the lock screen) |
| `network-manager-gnome` | `nm-applet` tray icon |
| `diodon` | Clipboard manager |
| `xserver-xorg-input-synaptics` | `synclient`, used by `touchpad.sh` |
| [`playerctl`](https://github.com/acrisci/playerctl/releases) | Media keys and the now-playing block (install the `.deb` from releases) |
| [Font Awesome](https://github.com/FortAwesome/Font-Awesome/releases) | Workspace and bar icons |
| Monaco font | Window title and rofi font (`font pango:monaco 11.5`) |

## Installation

1. **Clone the repo into i3's config directory.** i3 reads `~/.config/i3/config`.

   ```bash
   mv ~/.config/i3 ~/.config/i3.bak   # back up any existing config
   git clone https://github.com/cdrrazan/i3.git ~/.config/i3
   ```

   Or clone it somewhere else and symlink it:

   ```bash
   git clone https://github.com/cdrrazan/i3.git ~/dotfiles/i3
   ln -s ~/dotfiles/i3 ~/.config/i3
   ```

2. **Edit the machine-specific values.** Script paths use `~/.config/i3/`, so they work
   for any user once the repo is in place. These values still depend on the machine:

   | File | Setting | Change it to |
   |---|---|---|
   | `config` | `feh --bg-fill ~/Pictures/Wallpapers/pl.jpg` | your wallpaper |
   | `config` | `xrandr --dpi 120` | your display's DPI |
   | `i3blocks.conf` | `[iface] instance=wlx60a4b73674eb`, `[wifi] instance=wlp3s0` | your interfaces (`ip link`) |

3. **Make the scripts executable** (git normally keeps the bit):

   ```bash
   chmod +x ~/.config/i3/*.sh ~/.config/i3/i3lock-fancy-multimonitor/lock
   ```

4. **Create the screenshot folder** used by `$mod+Shift+s`:

   ```bash
   mkdir -p ~/Pictures/i3/Screenshot
   ```

5. **Validate and reload.** `i3 -C` checks the config without applying it:

   ```bash
   i3 -C -c ~/.config/i3/config
   ```

   Then press `$mod+Shift+r` to restart i3 in place.

## Keybindings

`$mod` is the **Super/Windows** key (`Mod4`).

<details>
<summary><strong>Full keybinding table</strong></summary>

| Keys | Action |
|---|---|
| `$mod+Return` | Open a terminal (`i3-sensible-terminal`) |
| `$mod+d` | rofi window switcher |
| `$mod+Shift+q` | Close the focused window |
| `$mod+j` / `k` / `l` / `;` | Focus left / down / up / right (arrow keys also work) |
| `$mod+Shift+j` / `k` / `l` / `;` | Move the window left / down / up / right (arrow keys also work) |
| `$mod+h` / `$mod+v` | Split horizontally / vertically |
| `$mod+f` | Toggle fullscreen |
| `$mod+s` / `w` / `e` | Stacked / tabbed / toggle split layout |
| `$mod+Shift+space` | Toggle floating |
| `$mod+space` | Switch focus between tiling and floating windows |
| `$mod+a` | Focus the parent container |
| `$mod+1` … `$mod+0` | Switch to workspace 1–10 |
| `$mod+Shift+1` … `$mod+Shift+0` | Move the window to workspace 1–10 |
| `$mod+Tab` | Go back to the previous workspace |
| `$mod+x` | Move the current workspace to the monitor on the right |
| `$mod+Shift+m` | Swap the workspaces shown on two monitors (`swap.sh`) |
| `$mod+r` | Resize mode (`j k l ;` or arrows, `Return`/`Esc` to leave) |
| `$mod+Shift+x` | Lock the screen |
| `$mod+Shift+s` | Screenshot to `~/Pictures/i3/Screenshot/` |
| `$mod+Shift+c` | Reload the config |
| `$mod+Shift+r` | Restart i3 in place |
| `$mod+Shift+e` | Exit i3 (asks first) |
| Volume / mute keys | `pactl` on sink 0, ±5 % |
| Brightness keys | `xbacklight` ±20 % |
| Play / pause / next / previous keys | `playerctl` |
| Touchpad toggle key | `touchpad.sh` |

</details>

## Workspaces

| Key | Name | Apps assigned |
|---|---|---|
| `$mod+1` | CMD | GNOME Terminal |
| `$mod+2` | Fox | Firefox, Chromium, Google Chrome |
| `$mod+3` | IDE | RubyMine, IntelliJ IDEA, Sublime Text |
| `$mod+4` | Chat | Slack, Telegram, Viber, Skype, YakYak |
| `$mod+5` | File | Thunar, VLC |
| `$mod+6` | PM | Trello, GitHub Desktop, NixNote2 |
| `$mod+7` | Grid | none |
| `$mod+8` | Code | none |
| `$mod+9` | Music | Spotify, AWS VPN Client |
| `$mod+0` | TMP | none |

To pin another app to a workspace, run `xprop`, click the app's window, take the
second string of `WM_CLASS(STRING)` and add a line to `config`:

```
assign [class="Firefox"] $workspace2
```

## Status bar

The bar runs `i3blocks -c ~/.config/i3/i3blocks.conf`. Blocks, left to right:
volume, disk, memory, network interface, Wi-Fi, CPU, load average, battery, date
and time, and the track playing in Spotify.

`i3blocks.conf` sets `command=/usr/share/i3blocks/$BLOCK_NAME`, so the bar runs the
block scripts **installed by the `i3blocks` package**. The `i3blocks/` folder here is
a copy of those scripts, kept for reference. To use the copies instead, point
`command=` at `~/.config/i3/i3blocks/$BLOCK_NAME`.

`status.toml` is an alternative configuration for
[i3status-rust](https://github.com/greshake/i3status-rust). `config` doesn't load it.

## Project structure

```
.
├── config                      # Main i3 config (loaded by i3)
├── config.legacy               # Older 5-workspace variant, kept for reference
├── i3blocks.conf               # Status bar layout for i3blocks
├── i3blocks/                   # Copies of the stock i3blocks scripts (GPL-3)
├── i3lock-fancy-multimonitor/  # Lock script + overlay images ($mod+Shift+x)
├── status.toml                 # Alternative bar config for i3status-rust
├── swap.sh                     # Swap workspaces between two monitors ($mod+Shift+m)
├── swap-legacy.py              # Legacy Python 2 version of swap.sh (used by config.legacy)
├── i3.py                       # i3 IPC Python library needed by swap-legacy.py (GPL-3)
└── touchpad.sh                 # Toggle the synaptics touchpad
```

## Checking changes

CI (`.github/workflows/ci.yml`) runs these on every push and pull request. Run them
locally before committing (needs `i3-wm` and `shellcheck`):

```bash
i3 -C -c config && i3 -C -c config.legacy
```

```bash
shellcheck swap.sh touchpad.sh i3lock-fancy-multimonitor/lock
```

## Setup guide (step by step)

These are the notes the config was built from. They follow
[Alex Booker's i3 tutorial](https://www.youtube.com/watch?v=j1I63wGcvU4).

<details>
<summary><strong>Enable multimedia keys</strong></summary>

1. Install `pactl` (in `pulseaudio-utils`) and `xbacklight`:

   ```bash
   sudo apt-get install pulseaudio-utils xbacklight
   ```

2. Install *playerctl*: download the `.deb` from
   https://github.com/acrisci/playerctl/releases, then run `sudo dpkg -i the_package.deb`.

3. The bindings in `config`:

   ```
   # Pulse Audio controls
   bindsym XF86AudioRaiseVolume exec --no-startup-id pactl set-sink-volume 0 +5% #increase sound volume
   bindsym XF86AudioLowerVolume exec --no-startup-id pactl set-sink-volume 0 -5% #decrease sound volume
   bindsym XF86AudioMute exec --no-startup-id pactl set-sink-mute 0 toggle # mute sound

   # Screen brightness controls
   bindsym XF86MonBrightnessUp exec xbacklight -inc 20 # increase screen brightness
   bindsym XF86MonBrightnessDown exec xbacklight -dec 20 # decrease screen brightness

   # Touchpad controls
   bindsym XF86TouchpadToggle exec ~/.config/i3/touchpad.sh # toggle touchpad

   # Media player controls
   bindsym XF86AudioPlay exec playerctl play
   bindsym XF86AudioPause exec playerctl pause
   bindsym XF86AudioNext exec playerctl next
   bindsym XF86AudioPrev exec playerctl previous
   ```

4. `touchpad.sh` toggles the touchpad with `synclient`:

   ```bash
   #!/bin/bash
   if synclient -l | grep "TouchpadOff .*=.*0" ; then
       synclient TouchpadOff=1 ;
   else
       synclient TouchpadOff=0 ;
   fi
   ```

</details>

<details>
<summary><strong>Set a custom wallpaper</strong></summary>

Install *feh* (`sudo apt-get install feh`) and point the `exec_always feh --bg-fill …`
line in `config` at your image.

</details>

<details>
<summary><strong>Install Font Awesome (workspace icons)</strong></summary>

1. Download the font zip from https://github.com/FortAwesome/Font-Awesome/releases.
2. Unzip it and copy the `.ttf` files to `/usr/share/fonts/` (or `~/.local/share/fonts/`), then run `fc-cache -f`.
3. Icon cheatsheet: https://fontawesome.com/icons

</details>

<details>
<summary><strong>Install a system font and apply it to GTK apps</strong></summary>

1. Download the fonts from https://github.com/supermarin/YosemiteSanFranciscoFont.
2. Copy the `.ttf` files to `/usr/share/fonts/` and run `fc-cache -f`.
3. Install lxappearance (`sudo apt-get install lxappearance`), launch it and set
   **Default font** to **SFNS Display**.

</details>

<details>
<summary><strong>Fix file manager (Nautilus, Nemo) icons</strong></summary>

Install the icons: `sudo apt-get install gnome-icon-theme-full`.

</details>

<details>
<summary><strong>Install the Arc GTK and Firefox themes</strong></summary>

1. GTK: follow the package install steps at https://github.com/horst3180/Arc-theme,
   then choose the theme in *lxappearance*.
2. Firefox: https://github.com/horst3180/arc-firefox-theme

</details>

<details>
<summary><strong>Use rofi instead of dmenu, with compton for transparency</strong></summary>

1. `sudo apt-get install rofi compton`
2. `config` binds `$mod+d` to `rofi -show window …` and starts `exec_always compton`.

</details>

<details>
<summary><strong>Use i3blocks instead of i3status</strong></summary>

1. Start from the default config: `cp /etc/i3blocks.conf ~/.config/i3/`.
2. Set `status_command i3blocks -c ~/.config/i3/i3blocks.conf` in the `bar {}` block.
3. Edit `~/.config/i3/i3blocks.conf`.

If the volume block shows the wrong value, use the PulseAudio mixer in the
`[volume]` section: `command=/usr/share/i3blocks/volume 5 pulse`.

</details>

## Contributing

Fixes and improvements are welcome. See [CONTRIBUTING.md](CONTRIBUTING.md) for the
branch and commit conventions and the checks to run before opening a pull request.

## Credits and third-party code

This repo bundles files written by other people. They keep their original licenses:

| Path | Author(s) | License |
|---|---|---|
| `i3.py` | Jure Ziberna | GPL-3.0-or-later |
| `i3blocks/*` | Vivien Didelot, Julien Bonjean, Pierre Mavro and others ([i3blocks](https://github.com/vivien/i3blocks)) | GPL-3.0-or-later |
| `i3lock-fancy-multimonitor/` | upstream author (no license header in the file) | not stated |

## License

The files written for this repository are released under the [MIT License](LICENSE).
The third-party files listed above keep their own licenses, given in their file headers.

## Author

**Rajan Bhattarai** ([@cdrrazan](https://github.com/cdrrazan))
