#!/bin/bash
CACHE=/tmp/.ddc_brightness
DISPLAY=1
STEP=10

[ ! -f "$CACHE" ] && echo 50 > "$CACHE"
val=$(<"$CACHE")

case "$1" in
  up)   val=$((val + STEP)); [ "$val" -gt 100 ] && val=100 ;;
  down) val=$((val - STEP)); [ "$val" -lt 0 ] && val=0 ;;
esac

echo "$val" > "$CACHE"
# run asynchronously so Waybar doesn't hang
(ddcutil -d $DISPLAY setvcp 10 "$val" >/dev/null 2>&1 &) &

