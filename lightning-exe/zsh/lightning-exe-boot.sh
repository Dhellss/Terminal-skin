#!/usr/bin/env bash
# lightning-exe-boot — LIGHTNING//EXE opening sequence
# A bolt forks down the sky and the screen flashes white, the banner crackles in,
# then a briefing with REAL info about your machine and session count.
#
#   LIGHTNING_BOOT=full   → full sequence (default)
#   LIGHTNING_BOOT=quick  → fastfetch only
#   LIGHTNING_BOOT=off    → nothing
# Press ctrl+c at any time to skip.

mode="${LIGHTNING_BOOT:-full}"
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
P=$'\e[38;2;79;214;255m'; S=$'\e[38;2;168;119;255m'; A=$'\e[38;2;255;243;92m'
W=$'\e[38;2;223;230;255m'; M=$'\e[38;2;107;118;166m'; D=$'\e[38;2;20;26;51m'; L=$'\e[38;2;79;214;255m'
OK=$'\e[1;38;2;79;214;255m'; EDGE=$'\e[1;38;2;255;255;255m'
B=$'\e[1m'; N=$'\e[0m'; FLASH=$'\e[48;2;210;210;211m'
ROWC=($'\e[1;38;2;79;214;255m' $'\e[1;38;2;94;198;255m' $'\e[1;38;2;109;182;255m' $'\e[1;38;2;124;166;255m' $'\e[1;38;2;140;149;255m' $'\e[1;38;2;155;133;255m')
NOISE=('╱' '╲' '│' '─' '·' '∙')
NN=${#NOISE[@]}
NOISE_P=90                 # % of hidden cells that flicker with noise
NAME='LIGHTNING//EXE'
RULE6='──────'
LETTERS='E X E'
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

intro() {                                      # storm: a bolt forks down the sky, then the screen flashes
  local f i y x h=$(( ROWS - 2 < 18 ? ROWS - 2 : 18 )) step
  local -a bx bc
  x=$(( COLS / 3 + RANDOM % (COLS / 3) ))
  for ((y = 1; y <= h; y++)); do                  # pre-plan a jagged path
    step=$(( RANDOM % 3 - 1 ))
    if (( step < 0 )); then bc[y]='╱'; elif (( step > 0 )); then bc[y]='╲'; else bc[y]='│'; fi
    bx[y]=$x; x=$(( x + step * 2 )); (( x < 2 )) && x=2; (( x > COLS - 2 )) && x=$(( COLS - 2 ))
  done
  printf '\e[H\e[2J'
  for ((i = 0; i < 12; i++)); do                  # distant rain
    printf '\e[%d;%dH%s╱' $(( 1 + RANDOM % h )) $(( 1 + RANDOM % COLS )) "$D"
  done
  for ((f = 1; f <= 6; f++)); do                  # the bolt grows downward
    for ((y = 1; y <= f * h / 6; y++)); do
      if (( y > (f - 1) * h / 6 )); then c=$W; else c=$P; fi
      printf '\e[%d;%dH%s%s' "$y" "${bx[y]}" "$c" "${bc[y]}"
    done
    (( f == 4 )) && printf '\e[%d;%dH%s╲' $(( f * h / 6 + 1 )) $(( bx[f * h / 6] + 2 )) "$A"
    sleep 0.035
  done
  for i in 1 2; do                                # thunder flash
    printf '\e[H%s' "$FLASH"
    for ((y = 1; y <= ROWS; y++)); do printf '\e[%d;1H%*s' "$y" "$COLS" ''; done
    printf '%s' "$N"; sleep 0.04
    printf '\e[H\e[2J'; sleep 0.06
  done
  printf '\e[H\e[2J%s' "$N"
}

# ── banner reveal ──────────────────────────────
FRAMES=14
reveal_state() {                               # sets st: 0 hidden · 1 edge · 2 shown
  if (( RANDOM % FRAMES < $1 )); then
    if (( $1 < FRAMES && RANDOM % 4 == 0 )); then st=1; else st=2; fi
  else st=0; fi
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
  printf '%s%s╲%s ' "$pad" "$M" "$W"
  for ((i = 0; i < ${#msg}; i += 5)); do printf '%s' "${msg:i:5}"; sleep 0.008; done
  dots=$(( BW - ${#msg} - 14 )); (( dots < 3 )) && dots=3
  rep '·' "$dots"
  printf ' %s%s %s⟦ %sZAP%s ⟧%s\n' "$D" "$REP" "$M" "$OK" "$M" "$N"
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

step "charging the storm cell"
step "building static"
step "striking the ground"

# tall window keeps the whole show; otherwise clear before the briefing
if (( ROWS < H + 34 )); then sleep 0.25; printf '\e[H\e[2J'; else printf '\n'; fi

# ── briefing with real data ────────────────────
count_file="$HOME/.cache/lightning-exe_sessions"
mkdir -p "${count_file%/*}"
n=$(cat "$count_file" 2>/dev/null); [[ "$n" =~ ^[0-9]+$ ]] || n=0
n=$(( n + 1 )); echo "$n" > "$count_file"

ip=$(ip -4 route get 1.1.1.1 2>/dev/null | awk '{for (i = 1; i <= NF; i++) if ($i == "src") print $(i + 1)}')
up=$(uptime -p 2>/dev/null | sed 's/^up //')

field() { printf '%s%s %s%s%s' "$M" "$1" "$W" "$2" "$N"; }
sep="${D}  ::  ${N}"
printf -v l1 '⟦ STRIKE #%03d ⟧' "$n"
l2='⟦ DISCHARGE ⟧'
printf -v gap '%*s' $(( ${#l1} - ${#l2} > 0 ? ${#l1} - ${#l2} : 0 )) ''

printf '  %s%s%s%s  ' "$B" "$P" "$l1" "$N"
printf '%s%s%s%s%s\n' "$(field rider "${USER:-$(id -un)}")" "$sep" "$(field storm "$(uname -n)")" "$sep" "$(field kernel "$(uname -r)")"
printf '  %s%s%s%s%s  ' "$B" "$L" "$l2" "$N" "$gap"
if [[ -n "$ip" ]]; then
  printf '%s%s%s\n' "$(field arc "$ip")" "$sep" "$(field 'charged' "${up:-?}")"
else
  printf '%s%s%s\n' "${P}no arc — the storm is silent${N}" "$sep" "$(field 'charged' "${up:-?}")"
fi
rep '─' 60
printf '  %s%s%s\n\n' "$D" "$REP" "$N"

# ── system info ────────────────────────────────
command -v fastfetch >/dev/null && fastfetch
