#!/bin/bash
LOCK=/tmp/space_switch.lock
if [ -e "$LOCK" ] && [ $(( $(date +%s%N 2>/dev/null | cut -c1-13) - $(stat -f %m "$LOCK") * 1000 )) -lt 300 ] 2>/dev/null; then
  exit 0
fi
touch "$LOCK"
sleep 0.05
skhd -k "ctrl - $1"
