#!/usr/bin/env bash
if pgrep -x waybar >/dev/null; then
    pkill -SIGUSR1 -x waybar   
else
    waybar >/dev/null 2>&1 & disown
fi

