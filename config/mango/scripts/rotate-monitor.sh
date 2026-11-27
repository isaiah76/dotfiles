#!/usr/bin/env bash

MON_NAME=$(mmsg get all-monitors | jq -r '.monitors[] | select(.focused == true or .active == true) | .name')

if [ -z "$MON_NAME" ] || [ "$MON_NAME" == "null" ]; then
  MON_NAME=$(wlr-randr | grep -v '^ ' | awk '{print $1}' | head -n 1)
fi

CURRENT=$(wlr-randr | awk -v mon="$MON_NAME" '$1==mon {f=1} f && /Transform:/ {print $2; exit}')

case "$CURRENT" in
normal) NEXT="90" ;;
90) NEXT="180" ;;
180) NEXT="270" ;;
270) NEXT="normal" ;;
*) NEXT="90" ;;
esac

wlr-randr --output "$MON_NAME" --transform "$NEXT"
notify-send -t 1200 -a 'mango-monitor' \
  -h string:x-canonical-private-synchronous:rotation \
  "Rotation" "Screen set to $NEXT"
