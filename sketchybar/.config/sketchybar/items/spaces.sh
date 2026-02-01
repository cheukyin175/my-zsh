#!/bin/bash

for sid in 1 2 3 B T; do
  sketchybar --add item space.$sid left \
    --set space.$sid \
    icon=$sid \
    icon.padding_left=10 \
    icon.padding_right=10 \
    icon.highlight_color=$ACCENT \
    label.padding_right=15 \
    label.color=$GREY \
    label.highlight_color=$WHITE \
    label.font="sketchybar-app-font:Regular:14.0" \
    background.color=$BACKGROUND_1 \
    background.drawing=on \
    click_script="aerospace workspace $sid"

  if [ "$sid" != "T" ]; then
    sketchybar --add item space_separator_$sid left \
      --set space_separator_$sid icon=" " icon.padding_left=4 icon.padding_right=4 background.drawing=off label.drawing=off
  fi
done

sketchybar --add item spaces_trigger left \
  --set spaces_trigger drawing=off script="$PLUGIN_DIR/spaces.sh" \
  --subscribe spaces_trigger aerospace_workspace_change front_app_switched
