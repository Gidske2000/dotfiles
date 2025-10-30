#!/bin/sh

# Get the current layout
current_layout=$(hyprctl getoption general:layout | awk 'NR==1{print $2}')

# Toggle between dwindle and master layouts
if [ "$current_layout" = "dwindle" ]; then
    hyprctl keyword general:layout "master"
else
    hyprctl keyword general:layout "dwindle"
fi

