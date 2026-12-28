#!/bin/sh
LOCK=/tmp/arrange.lock
[ -e "$LOCK" ] && [ $(( $(date +%s) - $(stat -f %m "$LOCK") )) -lt 3 ] && exit 0
touch "$LOCK"

sleep 3   # macOS のスペース再構築待ち
sketchybar --reload

rm -f "$LOCK"
