#!/bin/bash

sketchybar --add item calendar right \
  --set calendar \
    label.font="$FONT:Bold:15.0" \
    update_freq=30 \
    script="$PLUGIN_DIR/calendar.sh" \
  --subscribe calendar system_woke
