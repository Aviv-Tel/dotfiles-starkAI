#!/usr/bin/env bash

if ! pgrep -x "eww" > /dev/null; then
    eww daemon && sleep 0.5
fi

if eww active-windows | grep -qw "left_dock"; then
    eww close left_dock
    pkill -f "cava -p /tmp/eww_cava_hist" 2>/dev/null
    pkill -f "ascii_anim.sh" 2>/dev/null
    hyprctl keyword general:gaps_out "10,10,10,10" >/dev/null
else
    eww open left_dock
    hyprctl keyword general:gaps_out "10,10,10,344" >/dev/null
fi

