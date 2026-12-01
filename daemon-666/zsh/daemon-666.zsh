# ╔══════════════════════════════════════════════╗
# ║  DAEMON//666 — zsh layer                     ║
# ║  sourced from ~/.zshrc                       ║
# ╚══════════════════════════════════════════════╝

DAEMON_DIR="$HOME/.config/daemon-666"

# Opening sequence: full | quick | off
export DAEMON_BOOT="${DAEMON_BOOT:-full}"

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
zstyle ':completion:*:descriptions' format '%F{red}━━ %d ━━%f'
zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"

# ── Plugins (from pacman) ──────────────────────
ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE='fg=#5c2838'
[[ -f /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh ]] &&
  source /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh

if [[ -f /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh ]]; then
  source /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
  typeset -A ZSH_HIGHLIGHT_STYLES
  ZSH_HIGHLIGHT_STYLES[command]='fg=#f2d6dc,bold'
  ZSH_HIGHLIGHT_STYLES[builtin]='fg=#f2d6dc,bold'
  ZSH_HIGHLIGHT_STYLES[alias]='fg=#ff1f4b,bold'
  ZSH_HIGHLIGHT_STYLES[function]='fg=#ff1f4b,bold'
  ZSH_HIGHLIGHT_STYLES[precommand]='fg=#ffb000,bold,underline'
  ZSH_HIGHLIGHT_STYLES[unknown-token]='fg=#ff1f4b,bold'
  ZSH_HIGHLIGHT_STYLES[path]='fg=#ffb000'
  ZSH_HIGHLIGHT_STYLES[single-hyphen-option]='fg=#ffb000'
  ZSH_HIGHLIGHT_STYLES[double-hyphen-option]='fg=#ffb000'
  ZSH_HIGHLIGHT_STYLES[single-quoted-argument]='fg=#7ad151'
  ZSH_HIGHLIGHT_STYLES[double-quoted-argument]='fg=#7ad151'
  ZSH_HIGHLIGHT_STYLES[comment]='fg=#a05a6e,italic'
fi

# ── Tool colors ────────────────────────────────
export BAT_THEME="ansi"
export LESS="-R"
export EDITOR="${EDITOR:-nvim}"
export EZA_COLORS="di=38;2;255;176;0:ex=38;2;255;31;75;1:ln=38;2;255;176;0"

# ── Aliases ────────────────────────────────────
alias ls='eza --icons --group-directories-first'
alias ll='eza -lah --icons --group-directories-first --git'
alias tree='eza --tree --icons --level=3'
alias cat='bat --paging=never --style=plain'
alias grep='grep --color=auto'
alias cls='clear'
alias update='sudo pacman -Syu'
alias install='sudo pacman -S'
alias rain='cmatrix -b -C red'
alias hellrain='cmatrix -b -C red'
alias boot="DAEMON_BOOT=full $DAEMON_DIR/daemon-666-boot.sh"
alias summon='boot'
alias info='fastfetch'
alias pact='fastfetch'
alias scan='ss -tulpn'
alias myip='curl -s ifconfig.me; echo'

# ── Prompt ─────────────────────────────────────
command -v starship >/dev/null && eval "$(starship init zsh)"

# ── Opening sequence (once per terminal window) ─
if [[ -o interactive && -z "$DAEMON_BOOT_DONE" ]]; then
  export DAEMON_BOOT_DONE=1
  "$DAEMON_DIR/daemon-666-boot.sh"
fi
