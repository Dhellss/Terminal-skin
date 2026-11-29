# ╔══════════════════════════════════════════════╗
# ║  POISON//PIPE — zsh layer                    ║
# ║  sourced from ~/.zshrc                       ║
# ╚══════════════════════════════════════════════╝

POISON_DIR="$HOME/.config/poison-pipe"

# Opening sequence: full | quick | off
export POISON_BOOT="${POISON_BOOT:-full}"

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
zstyle ':completion:*:descriptions' format '%F{green}── %d ──%f'
zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"

# ── Plugins (from pacman) ──────────────────────
ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE='fg=#3a5a2b'
[[ -f /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh ]] &&
  source /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh

if [[ -f /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh ]]; then
  source /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
  typeset -A ZSH_HIGHLIGHT_STYLES
  ZSH_HIGHLIGHT_STYLES[command]='fg=#d8f5c8,bold'
  ZSH_HIGHLIGHT_STYLES[builtin]='fg=#d8f5c8,bold'
  ZSH_HIGHLIGHT_STYLES[alias]='fg=#7cff2e,bold'
  ZSH_HIGHLIGHT_STYLES[function]='fg=#7cff2e,bold'
  ZSH_HIGHLIGHT_STYLES[precommand]='fg=#b44dff,bold,underline'
  ZSH_HIGHLIGHT_STYLES[unknown-token]='fg=#ff3a6e,bold'
  ZSH_HIGHLIGHT_STYLES[path]='fg=#e6ff3a'
  ZSH_HIGHLIGHT_STYLES[single-hyphen-option]='fg=#3affc2'
  ZSH_HIGHLIGHT_STYLES[double-hyphen-option]='fg=#3affc2'
  ZSH_HIGHLIGHT_STYLES[single-quoted-argument]='fg=#7cff2e'
  ZSH_HIGHLIGHT_STYLES[double-quoted-argument]='fg=#7cff2e'
  ZSH_HIGHLIGHT_STYLES[comment]='fg=#6f9a5a,italic'
fi

# ── Tool colors ────────────────────────────────
export BAT_THEME="ansi"
export LESS="-R"
export EDITOR="${EDITOR:-nvim}"
export EZA_COLORS="di=38;2;230;255;58:ex=38;2;124;255;46;1:ln=38;2;58;255;194"

# ── Aliases ────────────────────────────────────
alias ls='eza --icons --group-directories-first'
alias ll='eza -lah --icons --group-directories-first --git'
alias tree='eza --tree --icons --level=3'
alias cat='bat --paging=never --style=plain'
alias grep='grep --color=auto'
alias cls='clear'
alias update='sudo pacman -Syu'
alias install='sudo pacman -S'
alias rain='cmatrix -b -C green'
alias acid='cmatrix -b -C green'
alias boot="POISON_BOOT=full $POISON_DIR/poison-pipe-boot.sh"
alias brew='boot'
alias info='fastfetch'
alias specimen='fastfetch'
alias scan='ss -tulpn'
alias myip='curl -s ifconfig.me; echo'

# ── Prompt ─────────────────────────────────────
command -v starship >/dev/null && eval "$(starship init zsh)"

# ── Opening sequence (once per terminal window) ─
if [[ -o interactive && -z "$POISON_BOOT_DONE" ]]; then
  export POISON_BOOT_DONE=1
  "$POISON_DIR/poison-pipe-boot.sh"
fi
