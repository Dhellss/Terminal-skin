# DAEMON//666

> **Hell series · Theme 15** — Something was running in the background all along. Crimson, molten gold, and horns.

![DAEMON//666 preview](../previews/15-daemon-666.png)

**Boot animation** (recorded from the real boot script):

![DAEMON//666 boot animation](../previews/15-daemon-666-boot.gif)

---

## What you get

| Layer | Details |
|-------|---------|
| **Boot sequence** | A summoning circle draws itself and two eyes open → the banner rises from below → a 3-step launch log → a briefing with your real user, host, kernel, IP and session number → fastfetch |
| **Prompt** (starship) | Two-line HUD, one solid bar — the tag melts into your path through spiked separators. User@host, path, git branch/status and language versions on the left; command time, MEM, IP, battery and clock on the right |
| **System info** (fastfetch) | Logo: an original horned daemon with slit gold eyes and fangs. Sections: `CONTRACT` · `VESSEL` · `SUMMONS`, with themed usage bars |
| **Terminal** (kitty) | Full 16-color palette, beam cursor with a trail, faint horned daemon watermark, themed tabs |
| **Shell** (zsh) | Syntax highlighting + autosuggestions in theme colors, `eza`/`bat` colors, handy aliases |

---

## Palette

| Role       | Color |
|------------|-------|
| Background | `#070004` |
| Foreground | `#f2d6dc` |
| Primary    | `#ff1f4b` |
| Secondary  | `#ffb000` |
| Accent     | `#8a0a2a` |
| Muted      | `#a05a6e` |
| Dim        | `#2e0614` |

---

## Install

```bash
git clone https://github.com/Dhellss/Terminal-skin
cd Terminal-skin/daemon-666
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
cd Terminal-skin/daemon-666
./uninstall.sh
```

Puts your previous configs back from the newest `.bak-*` files and disables the theme in `~/.zshrc`.

---

## Kitty shortcuts

| Shortcut | Action |
|----------|--------|
| `ctrl+shift+m` | Open a `hellrain` tab (cmatrix in red) |
| `ctrl+shift+i` | Show fastfetch in an overlay (any key closes it) |
| `ctrl+shift+enter` | Vertical split in the current folder |
| `ctrl+shift+a` then `↑` / `↓` | Window opacity up / down |

## Aliases

| Alias | Does |
|-------|------|
| `boot` / `summon` | Replay the full opening sequence |
| `info` / `pact` | fastfetch |
| `rain` / `hellrain` | cmatrix in theme color |
| `ls`, `ll`, `tree` | eza with icons |
| `cat` | bat, no paging |
| `update` / `install` | `sudo pacman -Syu` / `sudo pacman -S` |
| `scan` / `myip` | open ports / public IP |

---

## Tweaks

**Quick boot (skip the animation, fastfetch only)** or **no boot at all** — edit the line near the top of `~/.config/daemon-666/daemon-666.zsh`:

```bash
sed -i 's/DAEMON_BOOT:-full/DAEMON_BOOT:-quick/' ~/.config/daemon-666/daemon-666.zsh   # or :-off
```

Press `ctrl+c` during the boot to skip it once.

---

## Notes

- Every symbol in this theme exists in **JetBrainsMono Nerd Font** (installed by the installer), so nothing shows up as an empty box.
- The boot banner needs a window at least 69 columns wide; smaller windows get a one-line title instead.
- `percent.type: 3` in fastfetch shows a bar + number. On a very old fastfetch, change it to `1`.
- The battery and Wi-Fi lines only appear on machines that have them.
