#!/usr/bin/env bash
FILE="$HOME/.config/eww/todo.txt"
[ ! -f "$FILE" ] && printf "0|Stabilize orbital relay\n1|Purge sector 09 logs\n" > "$FILE"

case "$1" in
  list)
    awk -F'|' '{
      gsub(/"/, "\\\"", $2);
      printf "%s{\"id\":%d,\"done\":%s,\"text\":\"%s\"}", (NR>1?",":""), NR, ($1=="1"?"true":"false"), $2
    } END { print "" }' "$FILE" | sed 's/^/[/;s/$/]/'
    ;;
  toggle)
    awk -i inplace -F'|' -v line="$2" 'NR==line {$1 = ($1=="1"?"0":"1")} {print $1"|"$2}' "$FILE"
    ;;
  add)
    [ -n "$2" ] && echo "0|$2" >> "$FILE"
    ;;
  del)
    sed -i "${2}d" "$FILE"
    ;;
esac

