# ╔══════════════════════════════════════════════╗
# ║  LIGHTNING//EXE — zsh layer                  ║
# ║  sourced from ~/.zshrc                       ║
# ╚══════════════════════════════════════════════╝

LIGHTNING_DIR="$HOME/.config/lightning-exe"

# Opening sequence: full | quick | off
export LIGHTNING_BOOT="${LIGHTNING_BOOT:-full}"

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
zstyle ':completion:*:descriptions' format '%F{cyan}── %d ──%f'
zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"

# ── Plugins (from pacman) ──────────────────────
ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE='fg=#373f61'
[[ -f /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh ]] &&
  source /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh

if [[ -f /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh ]]; then
  source /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
  typeset -A ZSH_HIGHLIGHT_STYLES
  ZSH_HIGHLIGHT_STYLES[command]='fg=#dfe6ff,bold'
  ZSH_HIGHLIGHT_STYLES[builtin]='fg=#dfe6ff,bold'
  ZSH_HIGHLIGHT_STYLES[alias]='fg=#4fd6ff,bold'
  ZSH_HIGHLIGHT_STYLES[function]='fg=#4fd6ff,bold'
  ZSH_HIGHLIGHT_STYLES[precommand]='fg=#a877ff,bold,underline'
  ZSH_HIGHLIGHT_STYLES[unknown-token]='fg=#ff4d6d,bold'
  ZSH_HIGHLIGHT_STYLES[path]='fg=#fff35c'
  ZSH_HIGHLIGHT_STYLES[single-hyphen-option]='fg=#4fd6ff'
  ZSH_HIGHLIGHT_STYLES[double-hyphen-option]='fg=#4fd6ff'
  ZSH_HIGHLIGHT_STYLES[single-quoted-argument]='fg=#5cffb0'
  ZSH_HIGHLIGHT_STYLES[double-quoted-argument]='fg=#5cffb0'
  ZSH_HIGHLIGHT_STYLES[comment]='fg=#6b76a6,italic'
fi

# ── Tool colors ────────────────────────────────
export BAT_THEME="ansi"
export LESS="-R"
export EDITOR="${EDITOR:-nvim}"
export EZA_COLORS="di=38;2;255;243;92:ex=38;2;79;214;255;1:ln=38;2;79;214;255"

# ── Aliases ────────────────────────────────────
alias ls='eza --icons --group-directories-first'
alias ll='eza -lah --icons --group-directories-first --git'
alias tree='eza --tree --icons --level=3'
alias cat='bat --paging=never --style=plain'
alias grep='grep --color=auto'
alias cls='clear'
alias update='sudo pacman -Syu'
alias install='sudo pacman -S'
alias rain='cmatrix -b -C cyan'
alias thunder='cmatrix -b -C cyan'
alias boot="LIGHTNING_BOOT=full $LIGHTNING_DIR/lightning-exe-boot.sh"
alias strike='boot'
alias info='fastfetch'
alias radar='fastfetch'
alias scan='ss -tulpn'
alias myip='curl -s ifconfig.me; echo'

# ── Prompt ─────────────────────────────────────
command -v starship >/dev/null && eval "$(starship init zsh)"

# ── Opening sequence (once per terminal window) ─
if [[ -o interactive && -z "$LIGHTNING_BOOT_DONE" ]]; then
  export LIGHTNING_BOOT_DONE=1
  "$LIGHTNING_DIR/lightning-exe-boot.sh"
fi
