#!/usr/bin/env bash
if [ "$1" = "$FOCUSED_WORKSPACE" ]; then
  /run/current-system/sw/bin/sketchybar --set "$NAME" background.drawing=on background.color=0xffbb9af7 icon.color=0xff15161e label.color=0xff15161e
else
  /run/current-system/sw/bin/sketchybar --set "$NAME" background.drawing=on background.color=0x881a1b26 icon.color=0xffbb9af7 label.color=0xffbb9af7
fi
echo "NAME=$NAME 1=$1 FOCUSED=$FOCUSED_WORKSPACE rc=$?" >> /tmp/sbar_ae.log
