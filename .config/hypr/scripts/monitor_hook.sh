#!/bin/bash

sleep 1
HDMI_MON=$(hyprctl monitors | grep -oE 'HDMI[^ ]*' | head -n1)

if [ -n "$HDMI_MON" ]; then
    # Enable HDMI monitor if not already active
    hyprctl keyword monitor "$HDMI_MON,2560x1440@60,auto,1"

    # Move the special workspace 'steam' to that monitor
    hyprctl dispatch togglespecialworkspace steam
    hyprctl dispatch movecurrentworkspacetomonitor "$HDMI_MON"

    # Launch Steam (optional)
    steam &
fi

