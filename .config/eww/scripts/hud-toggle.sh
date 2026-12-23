#!/usr/bin/env bash

# Ensure the Eww daemon is running
if ! pgrep -x "eww" > /dev/null; then
    eww daemon
    sleep 0.5
fi

# Check if left_dock is currently open
if eww active-windows | grep -q "left_dock"; then
    eww close left_dock
    # Stop background cava stream to save CPU when HUD is hidden
    pkill -f "cava -p /tmp/eww_cava_config" 2>/dev/null

    # Reset compositor left margin/padding if applicable
    if command -v hyprctl &> /dev/null && [ -n "$HYPRLAND_INSTANCE_SIGNATURE" ]; then
        hyprctl keyword general:gaps_out "10,10,10,10" >/dev/null
    elif command -v swaymsg &> /dev/null && [ -n "$SWAYSOCK" ]; then
        swaymsg gaps left current set 0 >/dev/null
    elif command -v i3-msg &> /dev/null && [ -n "$I3SOCK" ]; then
        i3-msg gaps left current set 0 >/dev/null
    fi
else
    eww open left_dock

    # Push tiled windows 334px to the right on supported compositors
    if command -v hyprctl &> /dev/null && [ -n "$HYPRLAND_INSTANCE_SIGNATURE" ]; then
        # Format: top,right,bottom,left
        hyprctl keyword general:gaps_out "10,10,10,334" >/dev/null
    elif command -v swaymsg &> /dev/null && [ -n "$SWAYSOCK" ]; then
        swaymsg gaps left current set 334 >/dev/null
    elif command -v i3-msg &> /dev/null && [ -n "$I3SOCK" ]; then
        i3-msg gaps left current set 334 >/dev/null
    fi
fi

