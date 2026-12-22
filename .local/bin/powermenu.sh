#!/usr/bin/env bash

options="\n\n\n\n"

choice=$(printf "%b" "$options" | rofi -dmenu -i \
  -theme-str '
    window { width: 520px; }
    mainbox { children: [listview]; }
    listview { columns: 5; lines: 1; layout: vertical; spacing: 12px; }
    element { padding: 20px 0px; border-radius: 10px; }
    element-text { font: "JetBrainsMono Nerd Font 24"; horizontal-align: 0.5; vertical-align: 0.5; }
  ')

case "$choice" in
    "") systemctl poweroff ;;
    "") systemctl reboot ;;
    "") hyprctl dispatch exit ;;
    "") hyprlock ;;
    "") systemctl suspend ;;
esac
