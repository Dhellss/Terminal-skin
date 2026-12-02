#!/usr/bin/env bash
# neon-grid-boot — NEON//GRID opening sequence
# A neon sun rises over a scrolling synthwave grid, the banner flickers on like a tube sign,
# then a briefing with REAL info about your machine and session count.
#
#   NEON_BOOT=full   → full sequence (default)
#   NEON_BOOT=quick  → fastfetch only
#   NEON_BOOT=off    → nothing
# Press ctrl+c at any time to skip.

mode="${NEON_BOOT:-full}"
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
P=$'\e[38;2;255;43;214m'; S=$'\e[38;2;25;227;255m'; A=$'\e[38;2;255;181;71m'
W=$'\e[38;2;243;232;255m'; M=$'\e[38;2;138;111;176m'; D=$'\e[38;2;42;15;69m'; L=$'\e[38;2;25;227;255m'
OK=$'\e[1;38;2;25;227;255m'; EDGE=$'\e[1;38;2;255;255;255m'
B=$'\e[1m'; N=$'\e[0m'
ROWC=($'\e[1;38;2;255;43;214m' $'\e[1;38;2;235;59;217m' $'\e[1;38;2;216;74;221m' $'\e[1;38;2;196;90;224m' $'\e[1;38;2;177;106;228m' $'\e[1;38;2;157;121;231m' $'\e[1;38;2;138;137;235m' $'\e[1;38;2;118;152;238m' $'\e[1;38;2;99;168;242m' $'\e[1;38;2;79;184;245m' $'\e[1;38;2;60;199;249m')
NOISE=('░' '▒' '─' '│' '·' '∙')
NN=${#NOISE[@]}
NOISE_P=100                 # % of hidden cells that flicker with noise
NAME='NEON//GRID'
RULE6='══════'
LETTERS='G R I D'
SUBW=27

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

intro() {                                      # grid: a neon sun rises over a scrolling synthwave grid
  local f i j k y x d o hw cx=$(( COLS / 2 )) h=$(( ROWS - 2 < 18 ? ROWS - 2 : 18 )) hz
  local -a SW=(4 8 10 11 12 12)                  # sun half-width per row, top to bottom
  hz=$(( h * 9 / 20 )); (( hz < 7 )) && hz=7
  rep '─' "$COLS"; local floor=$REP
  rep '━' "$COLS"; local horizon=$REP
  for ((f = 0; f < 13; f++)); do
    printf '\e[H\e[2J'
    o=$(( f < 6 ? 6 - f : 0 ))                    # the sun climbs out of the horizon
    for ((j = 0; j < 6; j++)); do
      y=$(( hz - 6 + j + o )); (( y >= hz || y < 1 )) && continue
      hw=${SW[j]}; rep '█' $(( hw * 2 ))
      (( j >= 3 && (j + f) % 2 == 0 )) && rep '▀' $(( hw * 2 ))
      if (( j < 3 )); then printf '\e[%d;%dH%s%s' "$y" $(( cx - hw )) "$A" "$REP"
      else printf '\e[%d;%dH%s%s' "$y" $(( cx - hw )) "$P" "$REP"; fi
    done
    printf '\e[%d;1H%s%s' "$hz" "$S" "$horizon"
    for ((i = 1; i <= 7; i++)); do                # horizontal grid lines rush toward you
      d=$(( (3 * i + f % 3) * (3 * i + f % 3) / 15 ))
      (( d < 1 || hz + d > h )) && continue
      printf '\e[%d;1H%s%s' $(( hz + d )) "$M" "$floor"
    done
    for ((d = 1; hz + d <= h; d++)); do           # rays fanning out from the vanishing point
      for ((k = -7; k <= 7; k++)); do
        x=$(( cx + k * d * 3 )); (( x < 1 || x > COLS )) && continue
        if (( k < 0 )); then printf '\e[%d;%dH%s╱' $(( hz + d )) "$x" "$P"
        elif (( k > 0 )); then printf '\e[%d;%dH%s╲' $(( hz + d )) "$x" "$P"
        else printf '\e[%d;%dH%s│' $(( hz + d )) "$x" "$P"; fi
      done
    done
    sleep 0.05
  done
  printf '\e[H\e[2J%s' "$N"
}

# ── banner reveal ──────────────────────────────
FRAMES=14
reveal_state() {                               # sets st: 0 hidden · 1 edge · 2 shown
  local e=$(( $1 * (BW + 6) / FRAMES ))
  if (( $2 < e - 3 )); then
    if (( $1 == 6 || $1 == 10 )); then st=1; else st=2; fi
  elif (( $2 <= e )); then st=1; else st=0; fi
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
  printf '%s%s◈%s ' "$pad" "$M" "$W"
  for ((i = 0; i < ${#msg}; i += 5)); do printf '%s' "${msg:i:5}"; sleep 0.008; done
  dots=$(( BW - ${#msg} - 14 )); (( dots < 3 )) && dots=3
  rep '·' "$dots"
  printf ' %s%s %s⟦ %sLIVE%s ⟧%s\n' "$D" "$REP" "$M" "$OK" "$M" "$N"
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

step "booting the mainframe"
step "rendering the grid"
step "syncing to the beat"

# tall window keeps the whole show; otherwise clear before the briefing
if (( ROWS < H + 34 )); then sleep 0.25; printf '\e[H\e[2J'; else printf '\n'; fi

# ── briefing with real data ────────────────────
count_file="$HOME/.cache/neon-grid_sessions"
mkdir -p "${count_file%/*}"
n=$(cat "$count_file" 2>/dev/null); [[ "$n" =~ ^[0-9]+$ ]] || n=0
n=$(( n + 1 )); echo "$n" > "$count_file"

ip=$(ip -4 route get 1.1.1.1 2>/dev/null | awk '{for (i = 1; i <= NF; i++) if ($i == "src") print $(i + 1)}')
up=$(uptime -p 2>/dev/null | sed 's/^up //')

field() { printf '%s%s %s%s%s' "$M" "$1" "$W" "$2" "$N"; }
sep="${D}  ::  ${N}"
printf -v l1 '⟦ UPLINK #%03d ⟧' "$n"
l2='⟦ SIGNAL ⟧'
printf -v gap '%*s' $(( ${#l1} - ${#l2} > 0 ? ${#l1} - ${#l2} : 0 )) ''

printf '  %s%s%s%s  ' "$B" "$P" "$l1" "$N"
printf '%s%s%s%s%s\n' "$(field runner "${USER:-$(id -un)}")" "$sep" "$(field node "$(uname -n)")" "$sep" "$(field kernel "$(uname -r)")"
printf '  %s%s%s%s%s  ' "$B" "$L" "$l2" "$N" "$gap"
if [[ -n "$ip" ]]; then
  printf '%s%s%s\n' "$(field ip "$ip")" "$sep" "$(field 'online' "${up:-?}")"
else
  printf '%s%s%s\n' "${P}no uplink — running offline${N}" "$sep" "$(field 'online' "${up:-?}")"
fi
rep '═' 60
printf '  %s%s%s\n\n' "$D" "$REP" "$N"

# ── system info ────────────────────────────────
command -v fastfetch >/dev/null && fastfetch
