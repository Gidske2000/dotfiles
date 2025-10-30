
#!/bin/bash
MON="DP-1"  # change to your monitor name

# detect current mode
mode=$(hyprctl monitors | grep -A5 "$MON" | grep "current mode" | awk '{print $3}')

if [[ "$mode" == "3440x1440@144.000Hz" ]]; then
    # switch to PiP-friendly mode
    hyprctl keyword monitor "$MON,2560x1440@60,auto,1"
else
    # switch back to full ultrawide mode
    hyprctl keyword monitor "$MON,3440x1440@144,auto,1"
fi

