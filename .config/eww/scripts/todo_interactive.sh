#!/usr/bin/env bash
TODO_FILE="$HOME/.config/eww/todo.txt"
MONTH_KEY=$(date +%Y-%m)
CONTRIB_FILE="$HOME/.config/eww/contrib_${MONTH_KEY}.log"

# Forget previous months automatically
find "$HOME/.config/eww/" -name "contrib_*.log" ! -name "contrib_${MONTH_KEY}.log" -delete 2>/dev/null

[ ! -f "$TODO_FILE" ] && printf "0|Calibrate solar array\n0|Patch kernel telemetry\n" > "$TODO_FILE"
touch "$CONTRIB_FILE"

case "$1" in
  list)
    awk -F'|' '{
      gsub(/"/, "\\\"", $2);
      printf "%s{\"id\":%d,\"done\":%s,\"text\":\"%s\"}", (NR>1?",":""), NR, ($1=="1"?"true":"false"), $2
    } END { print "" }' "$TODO_FILE" | sed 's/^/[/;s/$/]/'
    ;;
  toggle)
    WAS_DONE=$(awk -F'|' -v line="$2" 'NR==line {print $1}' "$TODO_FILE")
    awk -i inplace -F'|' -v line="$2" 'NR==line {$1 = ($1=="1"?"0":"1")} {print $1"|"$2}' "$TODO_FILE"
    [ "$WAS_DONE" = "0" ] && echo "$(date +%d)" >> "$CONTRIB_FILE"
    ;;
  add)
    [ -n "$2" ] && echo "0|$2" >> "$TODO_FILE"
    ;;
  del)
    sed -i "${2}d" "$TODO_FILE"
    ;;
  heatmap)
    DAYS_IN_MONTH=$((10#$(date -d "$(date +%Y-%m-01) +1 month -1 day" +%d)))
    TODAY=$((10#$(date +%d)))
    TOTAL=$(wc -l < "$CONTRIB_FILE" | tr -d '[:space:]')
    [ -z "$TOTAL" ] && TOTAL=0
    BEST=0
    STREAK=0
    WEEKS="["

    for w in 0 1 2 3 4; do
      [ "$w" -gt 0 ] && WEEKS+=","
      WEEKS+="["
      FIRST_IN_WEEK=1
      for col in 1 2 3 4 5 6 7; do
        DAY_NUM=$((w * 7 + col))
        [ "$DAY_NUM" -gt "$DAYS_IN_MONTH" ] && break
        d=$(printf "%02d" "$DAY_NUM")
        COUNT=$(awk -v day="$d" '$0 == day {c++} END {print c+0}' "$CONTRIB_FILE")
        [ "$COUNT" -gt "$BEST" ] && BEST=$COUNT

        if [ "$DAY_NUM" -le "$TODAY" ]; then
          if [ "$COUNT" -gt 0 ]; then
            STREAK=$((STREAK + 1))
          elif [ "$DAY_NUM" -lt "$TODAY" ]; then
            STREAK=0
          fi
        fi

        LEVEL=0
        [ "$COUNT" -ge 1 ] && LEVEL=1
        [ "$COUNT" -ge 2 ] && LEVEL=2
        [ "$COUNT" -ge 4 ] && LEVEL=3
        [ "$COUNT" -ge 6 ] && LEVEL=4

        IS_TODAY="false"
        [ "$DAY_NUM" -eq "$TODAY" ] && IS_TODAY="true"
        [ "$FIRST_IN_WEEK" -eq 0 ] && WEEKS+=","
        FIRST_IN_WEEK=0
        WEEKS+="{\"day\":\"$d\",\"count\":$COUNT,\"level\":$LEVEL,\"today\":$IS_TODAY}"
      done
      WEEKS+="]"
    done
    WEEKS+="]"

    jq -n -c \
      --argjson weeks "$WEEKS" \
      --arg total "$TOTAL" \
      --arg streak "$STREAK" \
      --arg best "$BEST" \
      '{weeks: $weeks, total: $total, streak: $streak, best: $best}'
    ;;
esac

