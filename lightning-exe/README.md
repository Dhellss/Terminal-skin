# LIGHTNING//EXE

> **Storm series · Theme 14** — A black storm sky split by electric cyan and violet lightning.

![LIGHTNING//EXE preview](../previews/14-lightning-exe.png)

**Boot animation** (recorded from the real boot script):

![LIGHTNING//EXE boot animation](../previews/14-lightning-exe-boot.gif)

---

## What you get

| Layer | Details |
|-------|---------|
| **Boot sequence** | A lightning bolt forks down the sky and the screen flashes → the banner crackles in → a 3-step launch log → a briefing with your real user, host, kernel, IP and session number → fastfetch |
| **Prompt** (starship) | Two-line HUD, one solid bar — the tag cuts into your path through slanted, bolt-cut separators. User@host, path, git branch/status and language versions on the left; command time, MEM, IP, battery and clock on the right |
| **System info** (fastfetch) | Logo: a storm cloud splitting open with a lightning bolt. Sections: `STORMCELL` · `VOLTAGE` · `DISCHARGE`, with themed usage bars |
| **Terminal** (kitty) | Full 16-color palette, beam cursor with a trail, faint lightning bolt watermark, themed tabs |
| **Shell** (zsh) | Syntax highlighting + autosuggestions in theme colors, `eza`/`bat` colors, handy aliases |

---

## Palette

| Role       | Color |
|------------|-------|
| Background | `#03040c` |
| Foreground | `#dfe6ff` |
| Primary    | `#4fd6ff` |
| Secondary  | `#a877ff` |
| Accent     | `#fff35c` |
| Muted      | `#6b76a6` |
| Dim        | `#141a33` |

---

## Install

```bash
git clone https://github.com/Dhellss/Terminal-skin
cd Terminal-skin/lightning-exe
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
cd Terminal-skin/lightning-exe
./uninstall.sh
```

Puts your previous configs back from the newest `.bak-*` files and disables the theme in `~/.zshrc`.

---

## Kitty shortcuts

| Shortcut | Action |
|----------|--------|
| `ctrl+shift+m` | Open a `thunder` tab (cmatrix in cyan) |
| `ctrl+shift+i` | Show fastfetch in an overlay (any key closes it) |
| `ctrl+shift+enter` | Vertical split in the current folder |
| `ctrl+shift+a` then `↑` / `↓` | Window opacity up / down |

## Aliases

| Alias | Does |
|-------|------|
| `boot` / `strike` | Replay the full opening sequence |
| `info` / `radar` | fastfetch |
| `rain` / `thunder` | cmatrix in theme color |
| `ls`, `ll`, `tree` | eza with icons |
| `cat` | bat, no paging |
| `update` / `install` | `sudo pacman -Syu` / `sudo pacman -S` |
| `scan` / `myip` | open ports / public IP |

---

## Tweaks

**Quick boot (skip the animation, fastfetch only)** or **no boot at all** — edit the line near the top of `~/.config/lightning-exe/lightning-exe.zsh`:

```bash
sed -i 's/LIGHTNING_BOOT:-full/LIGHTNING_BOOT:-quick/' ~/.config/lightning-exe/lightning-exe.zsh   # or :-off
```

Press `ctrl+c` during the boot to skip it once.

---

## Notes

- Every symbol in this theme exists in **JetBrainsMono Nerd Font** (installed by the installer), so nothing shows up as an empty box.
- The boot banner needs a window at least 73 columns wide; smaller windows get a one-line title instead.
- `percent.type: 3` in fastfetch shows a bar + number. On a very old fastfetch, change it to `1`.
- The battery and Wi-Fi lines only appear on machines that have them.
