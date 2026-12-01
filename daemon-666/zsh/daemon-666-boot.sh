#!/usr/bin/env bash
# daemon-666-boot — DAEMON//666 opening sequence
# A summoning circle draws itself, two eyes open in the middle, the banner rises,
# then a briefing with REAL info about your machine and session count.
#
#   DAEMON_BOOT=full   → full sequence (default)
#   DAEMON_BOOT=quick  → fastfetch only
#   DAEMON_BOOT=off    → nothing
# Press ctrl+c at any time to skip.

mode="${DAEMON_BOOT:-full}"
[[ "$mode" == "off" ]] && exit 0
if [[ "$mode" == "quick" || ! -t 1 ]]; then
  command -v fastfetch >/dev/null && fastfetch
  exit 0
fi

# multibyte-safe string slicing needs a UTF-8 locale
case "${LC_ALL:-${LC_CTYPE:-${LANG:-}}}" in
  *[Uu][Tt][Ff]-8* | *[Uu][Tt][Ff]8*) ;;
  *) export LC_ALL=C.UTF-8 ;;
esac

DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
P=$'\e[38;2;255;31;75m'; S=$'\e[38;2;255;176;0m'; A=$'\e[38;2;138;10;42m'
W=$'\e[38;2;242;214;220m'; M=$'\e[38;2;160;90;110m'; D=$'\e[38;2;46;6;20m'; L=$'\e[38;2;255;176;0m'
OK=$'\e[1;38;2;255;176;0m'; EDGE=$'\e[1;38;2;255;176;0m'
B=$'\e[1m'; N=$'\e[0m'; FLASH=$'\e[48;2;210;25;62m'
ROWC=($'\e[1;38;2;255;31;75m' $'\e[1;38;2;255;56;62m' $'\e[1;38;2;255;80;50m' $'\e[1;38;2;255;105;37m' $'\e[1;38;2;255;130;24m' $'\e[1;38;2;255;154;11m')
NOISE=('▾' '·' '╳' '░' '∙')
NN=${#NOISE[@]}
NOISE_P=70                 # % of hidden cells that flicker with noise
NAME='DAEMON//666'
RULE6='━━━━━━'
LETTERS='6 6 6'
SUBW=25

COLS=$(tput cols 2>/dev/null || echo 80)
ROWS=$(tput lines 2>/dev/null || echo 24)

rep() { printf -v REP '%*s' "$2" ''; REP=${REP// /$1}; }   # rep <char> <n> → $REP

mapfile -t BANNER 2>/dev/null < "$DIR/banner.txt"
BW=0
for l in "${BANNER[@]}"; do (( ${#l} > BW )) && BW=${#l}; done
if (( ${#BANNER[@]} == 0 || BW + 4 > COLS || ROWS < 22 )); then
  BANNER=("$NAME"); BW=${#NAME}; ROWC=("$P")    # small window: one-line title instead
fi
H=${#BANNER[@]}
PAD=$(( (COLS - BW) / 2 )); (( PAD < 2 )) && PAD=2
printf -v pad '%*s' "$PAD" ''

printf '\e[H\e[2J\e[?25l'                    # clear + hide the cursor while animating
trap 'printf "\e[?25h\e[0m"' EXIT
trap 'exit 130' INT

intro() {                                      # summon: a circle of sigils draws itself, then eyes open
  local cx=$(( COLS / 2 )) cy=$(( (ROWS < 22 ? ROWS : 22) / 2 )) f k
  local -a CX=(0 5 9 13 16 17 18 17 16 13 9 5 0 -5 -9 -13 -16 -17 -18 -17 -16 -13 -9 -5)
  local -a CY=(-8 -8 -7 -6 -4 -2 0 2 4 6 7 8 8 8 7 6 4 2 0 -2 -4 -6 -7 -8)
  local -a IX=(0 5 9 10 9 5 0 -5 -9 -10 -9 -5)
  local -a IY=(-4 -3 -2 0 2 3 4 3 2 0 -2 -3)
  printf '\e[H\e[2J'
  for ((f = 0; f < 8; f++)); do                   # outer ring of sigils, three at a time
    for ((k = f * 3; k < f * 3 + 3; k++)); do
      if (( k % 2 )); then printf '\e[%d;%dH%s╳' $(( cy + CY[k] )) $(( cx + CX[k] )) "$D"
      else printf '\e[%d;%dH%s▾' $(( cy + CY[k] )) $(( cx + CX[k] )) "$P"; fi
    done
    (( f >= 2 )) && for ((k = (f - 2) * 2; k < (f - 2) * 2 + 2 && k < 12; k++)); do
      printf '\e[%d;%dH%s·' $(( cy + IY[k] )) $(( cx + IX[k] )) "$S"
    done
    sleep 0.045
  done
  printf '\e[%d;%dH%s▄██▀    ▀██▄' "$cy" $(( cx - 6 )) "$S"; sleep 0.25   # the eyes open
  printf '\e[H%s' "$FLASH"
  for ((k = 1; k <= ROWS; k++)); do printf '\e[%d;1H%*s' "$k" "$COLS" ''; done
  printf '%s' "$N"; sleep 0.05
  printf '\e[H\e[2J%s' "$N"
}

# ── banner reveal ──────────────────────────────
FRAMES=14
reveal_state() {                               # sets st: 0 hidden · 1 edge · 2 shown
  local d=$(( H - 1 - $3 )) e=$(( $1 * (H + 2) / FRAMES ))
  if (( d < e - 1 )); then st=2; elif (( d <= e )); then st=1; else st=0; fi
}
render() {
  local f=$1 y x line out ch j
  for ((y = 0; y < H; y++)); do
    line="${BANNER[y]}"; out=""
    for ((x = 0; x < ${#line}; x++)); do
      ch="${line:x:1}"
      if [[ "$ch" == " " ]]; then out+=" "; continue; fi
      reveal_state "$f" "$x" "$y"
      case $st in
        2) out+="${ROWC[y]}$ch" ;;
        1) out+="$EDGE$ch$N" ;;
        *) if (( RANDOM % 100 < NOISE_P )); then out+="$D${NOISE[RANDOM % NN]}"; else out+=" "; fi ;;
      esac
    done
    j=""
    :
    printf '%s%s%s%s\e[K\n' "$pad" "$j" "$out" "$N"
  done
}

step() {                                       # step "message" — a typed launch-log line
  local msg="$1" i dots
  printf '%s%s▾%s ' "$pad" "$M" "$W"
  for ((i = 0; i < ${#msg}; i += 5)); do printf '%s' "${msg:i:5}"; sleep 0.008; done
  dots=$(( BW - ${#msg} - 14 )); (( dots < 3 )) && dots=3
  rep '·' "$dots"
  printf ' %s%s %s[ %sBOUND%s ]%s\n' "$D" "$REP" "$M" "$OK" "$M" "$N"
  sleep 0.03
}

(( ROWS >= 20 && COLS >= 40 )) && intro

for ((f = 0; f <= FRAMES; f++)); do
  render "$f"
  (( f < FRAMES )) && { sleep 0.035; printf '\e[%dA' "$H"; }
done

# subtitle, centered under the banner
SP=$(( (COLS - SUBW) / 2 )); (( SP < 2 )) && SP=2
printf '%*s%s%s  %s//  %s%s%s%s  %s%s%s\n\n' "$SP" '' "$D" "$RULE6" "$M" "$B" "$S" "$LETTERS" "$N" "$D" "$RULE6" "$N"

step "drawing the summoning circle"
step "speaking the true name"
step "binding the daemon"

# tall window keeps the whole show; otherwise clear before the briefing
if (( ROWS < H + 34 )); then sleep 0.25; printf '\e[H\e[2J'; else printf '\n'; fi

# ── briefing with real data ────────────────────
count_file="$HOME/.cache/daemon-666_sessions"
mkdir -p "${count_file%/*}"
n=$(cat "$count_file" 2>/dev/null); [[ "$n" =~ ^[0-9]+$ ]] || n=0
n=$(( n + 1 )); echo "$n" > "$count_file"

ip=$(ip -4 route get 1.1.1.1 2>/dev/null | awk '{for (i = 1; i <= NF; i++) if ($i == "src") print $(i + 1)}')
up=$(uptime -p 2>/dev/null | sed 's/^up //')

field() { printf '%s%s %s%s%s' "$M" "$1" "$W" "$2" "$N"; }
sep="${D}  ::  ${N}"
printf -v l1 '[ PACT #%03d ]' "$n"
l2='[ SUMMONS ]'
printf -v gap '%*s' $(( ${#l1} - ${#l2} > 0 ? ${#l1} - ${#l2} : 0 )) ''

printf '  %s%s%s%s  ' "$B" "$P" "$l1" "$N"
printf '%s%s%s%s%s\n' "$(field summoner "${USER:-$(id -un)}")" "$sep" "$(field altar "$(uname -n)")" "$sep" "$(field kernel "$(uname -r)")"
printf '  %s%s%s%s%s  ' "$B" "$L" "$l2" "$N" "$gap"
if [[ -n "$ip" ]]; then
  printf '%s%s%s\n' "$(field sigil "$ip")" "$sep" "$(field 'bound' "${up:-?}")"
else
  printf '%s%s%s\n' "${P}no sigil — the daemon sleeps${N}" "$sep" "$(field 'bound' "${up:-?}")"
fi
rep '━' 60
printf '  %s%s%s\n\n' "$D" "$REP" "$N"

# ── system info ────────────────────────────────
command -v fastfetch >/dev/null && fastfetch
