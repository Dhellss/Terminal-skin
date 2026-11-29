# POISON//PIPE

> **Toxic series · Theme 13** — Toxic green and venom purple, bubbling out of a cracked flask.

![POISON//PIPE preview](../previews/13-poison-pipe.png)

**Boot animation** (recorded from the real boot script):

![POISON//PIPE boot animation](../previews/13-poison-pipe-boot.gif)

---

## What you get

| Layer | Details |
|-------|---------|
| **Boot sequence** | Toxin drips down the screen while bubbles rise → the banner melts in from the top → a 3-step launch log → a briefing with your real user, host, kernel, IP and session number → fastfetch |
| **Prompt** (starship) | Two-line HUD, one solid bar — the tag melts into your path through dripping liquid separators. User@host, path, git branch/status and language versions on the left; command time, MEM, IP, battery and clock on the right |
| **System info** (fastfetch) | Logo: a lab flask full of bubbling toxin. Sections: `SPECIMEN` · `COMPOUND` · `SPREAD`, with themed usage bars |
| **Terminal** (kitty) | Full 16-color palette, beam cursor with a trail, faint poison flask watermark, themed tabs |
| **Shell** (zsh) | Syntax highlighting + autosuggestions in theme colors, `eza`/`bat` colors, handy aliases |

---

## Palette

| Role       | Color |
|------------|-------|
| Background | `#050a03` |
| Foreground | `#d8f5c8` |
| Primary    | `#7cff2e` |
| Secondary  | `#b44dff` |
| Accent     | `#e6ff3a` |
| Muted      | `#6f9a5a` |
| Dim        | `#16300c` |

---

## Install

```bash
git clone https://github.com/Dhellss/Terminal-skin
cd Terminal-skin/poison-pipe
chmod +x install.sh
./install.sh
```

The installer will:
- Install the required packages via pacman
- Back up your existing configs (`.bak-TIMESTAMP`) before replacing them
- Copy the configs into `~/.config/`
- Add one source line to `~/.zshrc` (and switch off any other Terminal-skin theme so they never stack)
- Offer to make zsh your default shell

Then open a new kitty window.

## Uninstall

```bash
cd Terminal-skin/poison-pipe
./uninstall.sh
```

Puts your previous configs back from the newest `.bak-*` files and disables the theme in `~/.zshrc`.

---

## Kitty shortcuts

| Shortcut | Action |
|----------|--------|
| `ctrl+shift+m` | Open a `acid` tab (cmatrix in green) |
| `ctrl+shift+i` | Show fastfetch in an overlay (any key closes it) |
| `ctrl+shift+enter` | Vertical split in the current folder |
| `ctrl+shift+a` then `↑` / `↓` | Window opacity up / down |

## Aliases

| Alias | Does |
|-------|------|
| `boot` / `brew` | Replay the full opening sequence |
| `info` / `specimen` | fastfetch |
| `rain` / `acid` | cmatrix in theme color |
| `ls`, `ll`, `tree` | eza with icons |
| `cat` | bat, no paging |
| `update` / `install` | `sudo pacman -Syu` / `sudo pacman -S` |
| `scan` / `myip` | open ports / public IP |

---

## Tweaks

**Quick boot (skip the animation, fastfetch only)** or **no boot at all** — edit the line near the top of `~/.config/poison-pipe/poison-pipe.zsh`:

```bash
sed -i 's/POISON_BOOT:-full/POISON_BOOT:-quick/' ~/.config/poison-pipe/poison-pipe.zsh   # or :-off
```

Press `ctrl+c` during the boot to skip it once.

---

## Notes

- Every symbol in this theme exists in **JetBrainsMono Nerd Font** (installed by the installer), so nothing shows up as an empty box.
- The boot banner needs a window at least 78 columns wide; smaller windows get a one-line title instead.
- `percent.type: 3` in fastfetch shows a bar + number. On a very old fastfetch, change it to `1`.
- The battery and Wi-Fi lines only appear on machines that have them.
