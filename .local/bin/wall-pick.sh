#!/usr/bin/env bash
set -euo pipefail

export PATH="$HOME/.local/bin:/usr/local/bin:$PATH"

WALL_DIR="$HOME/.config/awww"
CACHE="$HOME/.cache/wall-index"
THUMB_DIR="$HOME/.cache/wall-thumbs"
THEME="$HOME/.config/rofi/wallpaper.rasi"

mkdir -p "$THUMB_DIR"

mapfile -d '' files < <(find "$WALL_DIR" -maxdepth 1 -type f \
    \( -iname '*.png' -o -iname '*.gif' -o -iname '*.jpg' -o -iname '*.jpeg' -o -iname '*.webp' \) \
    -print0 | sort -z)

count=${#files[@]}
[ "$count" -eq 0 ] && exit 1

cols=$(( count < 4 ? count : 4 ))
rows=$(( (count + cols - 1) / cols ))
[ "$rows" -gt 2 ] && rows=2

win_width=$(( cols * 147 + (cols - 1) * 8 + 22 ))

idx=$(
    for f in "${files[@]}"; do
        name=$(basename "$f")
        thumb="$THUMB_DIR/${name}.png"
        if [ ! -f "$thumb" ] || [ "$f" -nt "$thumb" ]; then
            if command -v magick >/dev/null 2>&1; then
                magick "${f}[0]" -thumbnail 256x256^ -gravity center -extent 256x256 "$thumb" 2>/dev/null || thumb="$f"
            elif command -v convert >/dev/null 2>&1; then
                convert "${f}[0]" -thumbnail 256x256^ -gravity center -extent 256x256 "$thumb" 2>/dev/null || thumb="$f"
            else
                thumb="$f"
            fi
        fi
        printf '%s\0icon\x1f%s\n' "$name" "$thumb"
    done | rofi -dmenu -show-icons -format i -i -p "WALL" -theme "$THEME" \
        -theme-str "window { width: ${win_width}px; } listview { columns: ${cols}; lines: ${rows}; }"
) || exit 0

[ -z "$idx" ] && exit 0

awww img "${files[$idx]}" --transition-type grow --transition-duration 1.2 --transition-fps 60
echo "$idx" > "$CACHE"

