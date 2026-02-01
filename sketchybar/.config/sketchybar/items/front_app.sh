#!/bin/bash

sketchybar --add item front_app_spacer left \
  --set front_app_spacer icon=" " icon.padding_left=8 icon.padding_right=8 background.drawing=off label.drawing=off

sketchybar --add item front_app left \
  --set front_app \
    label.font="$FONT:Bold:12.0" \
    icon.background.drawing=on \
    icon.background.image.scale=0.8 \
    background.drawing=off \
    script="$PLUGIN_DIR/front_app.sh" \
  --subscribe front_app front_app_switched
