#!/bin/bash
if [ "$1" = "$FOCUSED_WORKSPACE" ]; then
  sketchybar --set $NAME background.drawing=on label.color=0xff00e5ff
else
  sketchybar --set $NAME background.drawing=off label.color=0xff607d8b
fi
