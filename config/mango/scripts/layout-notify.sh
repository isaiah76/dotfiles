#!/usr/bin/env bash

mmsg dispatch switch_layout
sleep 0.05

raw=$(mmsg get all-monitors | jq -r '.monitors[] | select(.focused == true or .active == true) | (.layout // .layout_name // .layout_symbol)')

case "$raw" in
t | T) name="Tile" ;;
s | S) name="Scroller" ;;
g | G) name="Grid" ;;
d | D) name="Deck" ;;
m | M) name="Monocle" ;;
c | C) name="Center Tile" ;;
v | V) name="Vertical Tile" ;;
*) name="${raw^}" ;;
esac

notify-send -t 1200 -a 'mango-layout' \
  -h string:x-canonical-private-synchronous:layout \
  "Layout" "$name"
