#!/usr/bin/env bash
export LANG="${LANG:-en_US.UTF-8}"

FRAMES="$HOME/.config/fastfetch/frames"
FRAME_DELAY=0.15  # <-- Adjusted from 0.08 to 0.15 seconds per frame
GAP=2

mapfile -t files < <(printf '%s\n' "$FRAMES"/frame*.txt | sort -V)
(( ${#files[@]} )) || exec "${SHELL:-/bin/bash}"

mapfile -t info < <(fastfetch --logo none --pipe false)

# Widest art line across all frames, and widest info line with ANSI stripped
art_w=0
for f in "${files[@]}"; do
  while IFS= read -r l; do
    (( ${#l} > art_w )) && art_w=${#l}
  done < "$f"
done

info_w=0
for l in "${info[@]}"; do
  s=$(sed 's/\x1b\[[0-9;]*m//g' <<< "$l")
  (( ${#s} > info_w )) && info_w=${#s}
done

hex_to_ansi() {
  local h="${1#\#}"
  printf '\033[38;2;%d;%d;%dm' "0x${h:0:2}" "0x${h:2:2}" "0x${h:4:2}"
}

frame_color() {
  local i=$1
  if (( i <= 3 )); then echo "#b8860b"
  elif (( i <= 15 )); then echo "#c9c9cc"
  else echo "#800020"
  fi
}

cleanup() { printf '\033[?25h\033[0m'; }
trap cleanup EXIT
trap 'cleanup; exec "${SHELL:-/bin/bash}"' INT TERM

resized=1
trap 'resized=1' WINCH

clear
printf '\033[?25l'

i=0
while true; do
  read -r ROWS COLS < <(stty size)
  if (( resized )); then clear; resized=0; fi

  mapfile -t art < "${files[i]}"
  ansi=$(hex_to_ansi "$(frame_color $((i + 1)))")
  printf '\033[H'

  if (( COLS >= art_w + GAP + info_w )); then
    # Wide: art on the left, info on the right
    rows=${#art[@]}
    (( ${#info[@]} > rows )) && rows=${#info[@]}
    for (( r = 0; r < rows; r++ )); do
      line="${art[r]:-}"
      pad=$(( art_w - ${#line} ))
      printf '%s%s%*s\033[0m%*s%s\033[K\n' "$ansi" "$line" "$pad" "" "$GAP" "" "${info[r]:-}"
    done
  else
    # Narrow: art centered on top, info stacked below
    pad=$(( (COLS - art_w) / 2 )); (( pad < 0 )) && pad=0
    for line in "${art[@]}"; do
      printf '%s%*s%s\033[0m\033[K\n' "$ansi" "$pad" "" "$line"
    done
    printf '\n'
    for line in "${info[@]}"; do
      printf '%*s%s\033[K\n' "$pad" "" "$line"
    done
  fi

  i=$(( (i + 1) % ${#files[@]} ))

  # Exit animation and launch shell on any keypress
  if IFS= read -rsn1 -t "$FRAME_DELAY" _; then
    read -rsn5 -t 0.001 _ 2>/dev/null # Flush extra bytes from arrow/function keys
    cleanup
    exec "${SHELL:-/bin/bash}"
  fi
done

