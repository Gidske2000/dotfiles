#!/bin/sh

# Toggle Waybar visibility using SIGUSR1 signal
killall -SIGUSR1 waybar &

# Toggle borders for the active window
WID=$(hyprctl activewindow -j | jq -r '.address')
has_noborder=$(hyprctl clients -j | jq -r --arg WID "$WID" '.[] | select(.address == $WID) | .rules | any(. == "no_border")')

if [ "$has_noborder" = "true" ]; then
    # If it has the rule, remove it (unset the dynamic tag)
    hyprctl dispatch windowrule unset no_border,"address:$WID"
else
    # If it doesn't have the rule, apply it
    hyprctl dispatch windowrule no_border,address:"$WID"
fi

