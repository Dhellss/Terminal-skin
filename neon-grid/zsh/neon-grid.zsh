# ╔══════════════════════════════════════════════╗
# ║  NEON//GRID — zsh layer                      ║
# ║  sourced from ~/.zshrc                       ║
# ╚══════════════════════════════════════════════╝

NEON_DIR="$HOME/.config/neon-grid"

# Opening sequence: full | quick | off
export NEON_BOOT="${NEON_BOOT:-full}"

# ── History ────────────────────────────────────
HISTFILE="$HOME/.zsh_history"
HISTSIZE=10000
SAVEHIST=10000
setopt HIST_IGNORE_ALL_DUPS SHARE_HISTORY INC_APPEND_HISTORY
setopt AUTO_CD INTERACTIVE_COMMENTS

# ── Completion ─────────────────────────────────
autoload -Uz compinit && compinit
zstyle ':completion:*' menu select
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'
zstyle ':completion:*:descriptions' format '%F{magenta}══ %d ══%f'
zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"

# ── Plugins (from pacman) ──────────────────────
ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE='fg=#503570'
[[ -f /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh ]] &&
  source /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh

if [[ -f /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh ]]; then
  source /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
  typeset -A ZSH_HIGHLIGHT_STYLES
  ZSH_HIGHLIGHT_STYLES[command]='fg=#f3e8ff,bold'
  ZSH_HIGHLIGHT_STYLES[builtin]='fg=#f3e8ff,bold'
  ZSH_HIGHLIGHT_STYLES[alias]='fg=#ff2bd6,bold'
  ZSH_HIGHLIGHT_STYLES[function]='fg=#ff2bd6,bold'
  ZSH_HIGHLIGHT_STYLES[precommand]='fg=#19e3ff,bold,underline'
  ZSH_HIGHLIGHT_STYLES[unknown-token]='fg=#ff3860,bold'
  ZSH_HIGHLIGHT_STYLES[path]='fg=#ffb547'
  ZSH_HIGHLIGHT_STYLES[single-hyphen-option]='fg=#19e3ff'
  ZSH_HIGHLIGHT_STYLES[double-hyphen-option]='fg=#19e3ff'
  ZSH_HIGHLIGHT_STYLES[single-quoted-argument]='fg=#4dffa6'
  ZSH_HIGHLIGHT_STYLES[double-quoted-argument]='fg=#4dffa6'
  ZSH_HIGHLIGHT_STYLES[comment]='fg=#8a6fb0,italic'
fi

# ── Tool colors ────────────────────────────────
export BAT_THEME="ansi"
export LESS="-R"
export EDITOR="${EDITOR:-nvim}"
export EZA_COLORS="di=38;2;255;181;71:ex=38;2;255;43;214;1:ln=38;2;25;227;255"

# ── Aliases ────────────────────────────────────
alias ls='eza --icons --group-directories-first'
alias ll='eza -lah --icons --group-directories-first --git'
alias tree='eza --tree --icons --level=3'
alias cat='bat --paging=never --style=plain'
alias grep='grep --color=auto'
alias cls='clear'
alias update='sudo pacman -Syu'
alias install='sudo pacman -S'
alias rain='cmatrix -b -C magenta'
alias laserrain='cmatrix -b -C magenta'
alias boot="NEON_BOOT=full $NEON_DIR/neon-grid-boot.sh"
alias jackin='boot'
alias info='fastfetch'
alias uplink='fastfetch'
alias scan='ss -tulpn'
alias myip='curl -s ifconfig.me; echo'

# ── Prompt ─────────────────────────────────────
command -v starship >/dev/null && eval "$(starship init zsh)"

# ── Opening sequence (once per terminal window) ─
if [[ -o interactive && -z "$NEON_BOOT_DONE" ]]; then
  export NEON_BOOT_DONE=1
  "$NEON_DIR/neon-grid-boot.sh"
fi
