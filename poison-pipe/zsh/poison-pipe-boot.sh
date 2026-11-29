#!/usr/bin/env bash
# poison-pipe-boot — POISON//PIPE opening sequence
# Toxin drips down the screen as bubbles rise, the banner melts in from the top,
# then a briefing with REAL info about your machine and session count.
#
#   POISON_BOOT=full   → full sequence (default)
#   POISON_BOOT=quick  → fastfetch only
#   POISON_BOOT=off    → nothing
# Press ctrl+c at any time to skip.

mode="${POISON_BOOT:-full}"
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
P=$'\e[38;2;124;255;46m'; S=$'\e[38;2;180;77;255m'; A=$'\e[38;2;230;255;58m'
W=$'\e[38;2;216;245;200m'; M=$'\e[38;2;111;154;90m'; D=$'\e[38;2;22;48;12m'; L=$'\e[38;2;58;255;194m'
OK=$'\e[1;38;2;124;255;46m'; EDGE=$'\e[1;38;2;230;255;58m'
B=$'\e[1m'; N=$'\e[0m'
ROWC=($'\e[1;38;2;124;255;46m' $'\e[1;38;2;131;233;71m' $'\e[1;38;2;138;212;97m' $'\e[1;38;2;144;190;122m' $'\e[1;38;2;151;169;148m' $'\e[1;38;2;158;147;173m' $'\e[1;38;2;165;125;198m' $'\e[1;38;2;172;104;224m')
NOISE=('∘' '°' '·' '∴' '≋' '░')
NN=${#NOISE[@]}
NOISE_P=60                 # % of hidden cells that flicker with noise
NAME='POISON//PIPE'
RULE6='──────'
LETTERS='P I P E'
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

intro() {                                      # drip: toxin falls, bubbles rise
  local f i n=14 h=$(( ROWS - 2 < 16 ? ROWS - 2 : 16 )) y len
  local -a dx dd bx by
  for ((i = 0; i < n; i++)); do dx[i]=$(( (i + 1) * COLS / (n + 1) + RANDOM % 3 - 1 )); dd[i]=$(( RANDOM % 4 )); done
  for ((i = 0; i < n; i++)); do bx[i]=$(( RANDOM % (COLS - 2) + 1 )); by[i]=$(( h - RANDOM % 3 )); done
  for ((f = 0; f < 11; f++)); do
    printf '\e[H\e[2J'
    for ((i = 0; i < n; i++)); do                  # drips: a trail with a fat drop at the end
      len=$(( (f - dd[i]) * 2 )); (( len < 1 )) && continue; (( len > h - 1 )) && len=$(( h - 1 ))
      for ((y = 1; y < len; y++)); do printf '\e[%d;%dH%s│' "$y" "${dx[i]}" "$D"; done
      if (( len >= h - 1 )); then printf '\e[%d;%dH%s∘°∘' "$h" $(( dx[i] - 1 )) "$A"
      else printf '\e[%d;%dH%s•' "$len" "${dx[i]}" "$P"; fi
    done
    for ((i = 0; i < n; i++)); do                  # bubbles drifting up from the floor
      y=$(( by[i] - f )); (( y < 1 )) && continue
      if (( i % 2 )); then printf '\e[%d;%dH%s∘' "$y" "${bx[i]}" "$S"; else printf '\e[%d;%dH%s°' "$y" "${bx[i]}" "$M"; fi
    done
    sleep 0.04
  done
  printf '\e[H\e[2J%s' "$N"
}

# ── banner reveal ──────────────────────────────
FRAMES=14
reveal_state() {                               # sets st: 0 hidden · 1 edge · 2 shown
  local e=$(( $1 * (H + 3) / FRAMES ))
  if (( $3 < e - 2 )); then st=2; elif (( $3 <= e )); then st=1; else st=0; fi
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
  printf '%s%s∴%s ' "$pad" "$M" "$W"
  for ((i = 0; i < ${#msg}; i += 5)); do printf '%s' "${msg:i:5}"; sleep 0.008; done
  dots=$(( BW - ${#msg} - 14 )); (( dots < 3 )) && dots=3
  rep '·' "$dots"
  printf ' %s%s %s⟦ %sTOXIC%s ⟧%s\n' "$D" "$REP" "$M" "$OK" "$M" "$N"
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

step "mixing the compound"
step "sealing the vial"
step "releasing the toxin"

# tall window keeps the whole show; otherwise clear before the briefing
if (( ROWS < H + 34 )); then sleep 0.25; printf '\e[H\e[2J'; else printf '\n'; fi

# ── briefing with real data ────────────────────
count_file="$HOME/.cache/poison-pipe_sessions"
mkdir -p "${count_file%/*}"
n=$(cat "$count_file" 2>/dev/null); [[ "$n" =~ ^[0-9]+$ ]] || n=0
n=$(( n + 1 )); echo "$n" > "$count_file"

ip=$(ip -4 route get 1.1.1.1 2>/dev/null | awk '{for (i = 1; i <= NF; i++) if ($i == "src") print $(i + 1)}')
up=$(uptime -p 2>/dev/null | sed 's/^up //')

field() { printf '%s%s %s%s%s' "$M" "$1" "$W" "$2" "$N"; }
sep="${D}  ::  ${N}"
printf -v l1 '⟦ DOSE #%03d ⟧' "$n"
l2='⟦ SPREAD ⟧'
printf -v gap '%*s' $(( ${#l1} - ${#l2} > 0 ? ${#l1} - ${#l2} : 0 )) ''

printf '  %s%s%s%s  ' "$B" "$P" "$l1" "$N"
printf '%s%s%s%s%s\n' "$(field patient "${USER:-$(id -un)}")" "$sep" "$(field lab "$(uname -n)")" "$sep" "$(field kernel "$(uname -r)")"
printf '  %s%s%s%s%s  ' "$B" "$L" "$l2" "$N" "$gap"
if [[ -n "$ip" ]]; then
  printf '%s%s%s\n' "$(field vector "$ip")" "$sep" "$(field 'infected' "${up:-?}")"
else
  printf '%s%s%s\n' "${P}no vector — quarantined${N}" "$sep" "$(field 'infected' "${up:-?}")"
fi
rep '─' 60
printf '  %s%s%s\n\n' "$D" "$REP" "$N"

# ── system info ────────────────────────────────
command -v fastfetch >/dev/null && fastfetch
