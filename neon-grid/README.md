# NEON//GRID

> **Cyber series · Theme 16** — A synthwave sun sinking into an endless neon grid. Hot pink, laser cyan, sunset gold.

![NEON//GRID preview](../previews/16-neon-grid.png)

**Boot animation** (recorded from the real boot script):

![NEON//GRID boot animation](../previews/16-neon-grid-boot.gif)

---

## What you get

| Layer | Details |
|-------|---------|
| **Boot sequence** | A neon sun rises over a scrolling synthwave grid → the banner flickers on like a tube sign → a 3-step launch log → a briefing with your real user, host, kernel, IP and session number → fastfetch |
| **Prompt** (starship) | Two-line HUD, one solid bar — the tag slides into your path through chrome trapezoid separators. User@host, path, git branch/status and language versions on the left; command time, MEM, IP, battery and clock on the right |
| **System info** (fastfetch) | Logo: a striped synthwave sun sinking behind a neon grid. Sections: `MAINFRAME` · `HARDWARE` · `UPLINK`, with themed usage bars |
| **Terminal** (kitty) | Full 16-color palette, beam cursor with a trail, faint synthwave sun watermark, themed tabs |
| **Shell** (zsh) | Syntax highlighting + autosuggestions in theme colors, `eza`/`bat` colors, handy aliases |

---

## Palette

| Role       | Color |
|------------|-------|
| Background | `#0b0118` |
| Foreground | `#f3e8ff` |
| Primary    | `#ff2bd6` |
| Secondary  | `#19e3ff` |
| Accent     | `#ffb547` |
| Muted      | `#8a6fb0` |
| Dim        | `#2a0f45` |

---

## Install

```bash
git clone https://github.com/Dhellss/Terminal-skin
cd Terminal-skin/neon-grid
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
cd Terminal-skin/neon-grid
./uninstall.sh
```

Puts your previous configs back from the newest `.bak-*` files and disables the theme in `~/.zshrc`.

---

## Kitty shortcuts

| Shortcut | Action |
|----------|--------|
| `ctrl+shift+m` | Open a `laserrain` tab (cmatrix in magenta) |
| `ctrl+shift+i` | Show fastfetch in an overlay (any key closes it) |
| `ctrl+shift+enter` | Vertical split in the current folder |
| `ctrl+shift+a` then `↑` / `↓` | Window opacity up / down |

## Aliases

| Alias | Does |
|-------|------|
| `boot` / `jackin` | Replay the full opening sequence |
| `info` / `uplink` | fastfetch |
| `rain` / `laserrain` | cmatrix in theme color |
| `ls`, `ll`, `tree` | eza with icons |
| `cat` | bat, no paging |
| `update` / `install` | `sudo pacman -Syu` / `sudo pacman -S` |
| `scan` / `myip` | open ports / public IP |

---

## Tweaks

**Quick boot (skip the animation, fastfetch only)** or **no boot at all** — edit the line near the top of `~/.config/neon-grid/neon-grid.zsh`:

```bash
sed -i 's/NEON_BOOT:-full/NEON_BOOT:-quick/' ~/.config/neon-grid/neon-grid.zsh   # or :-off
```

Press `ctrl+c` during the boot to skip it once.

---

## Notes

- Every symbol in this theme exists in **JetBrainsMono Nerd Font** (installed by the installer), so nothing shows up as an empty box.
- The boot banner needs a window at least 56 columns wide; smaller windows get a one-line title instead.
- `percent.type: 3` in fastfetch shows a bar + number. On a very old fastfetch, change it to `1`.
- The battery and Wi-Fi lines only appear on machines that have them.
