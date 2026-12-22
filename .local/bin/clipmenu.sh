#!/usr/bin/env bash

# Toggle rofi if already open
if pgrep -x "rofi" > /dev/null; then
    pkill -x "rofi"
    exit 0
fi

clear_opt=$'0\t  Clear History'
empty_opt=$'0\tClipboard is empty'

while true; do
    history=$(cliphist list)

    if [ -n "$history" ]; then
        menu="$history"$'\n'"$clear_opt"
    else
        menu="$empty_opt"
    fi

    choice=$(printf "%s\n" "$menu" | rofi -dmenu -i \
        -p "" \
        -mesg "Enter: Copy  |  Alt+D: Delete item" \
        -display-columns 2 \
        -display-column-separator $'\t' \
        -kb-custom-1 "Alt+d" \
        -theme ~/.config/rofi/hud.rasi \
        -theme-str '
            mainbox { children: [ inputbar, message, listview ]; }
            message { padding: 4px 8px; border-radius: 6px; background-color: #4A0E1A40; }
            textbox { font: "JetBrainsMono Nerd Font 9"; text-color: @fg; }
            entry { placeholder: "Search clipboard..."; }
        ')

    exit_code=$?

    # 1 = Escape / clicked outside
    if [ "$exit_code" -eq 1 ] || [ -z "$choice" ]; then
        exit 0
    fi

    # 10 = Custom keybind 1 (Alt+D)
    if [ "$exit_code" -eq 10 ]; then
        if [ "$choice" != "$clear_opt" ] && [ "$choice" != "$empty_opt" ]; then
            printf "%s" "$choice" | cliphist delete
        fi
        continue
    fi

    # 0 = Normal selection (Enter)
    case "$choice" in
        "$clear_opt")
            cliphist wipe
            wl-copy -c
            notify-send "Clipboard" "History cleared"
            exit 0
            ;;
        "$empty_opt")
            exit 0
            ;;
        *)
            printf "%s" "$choice" | cliphist decode | wl-copy
            exit 0
            ;;
    esac
done

