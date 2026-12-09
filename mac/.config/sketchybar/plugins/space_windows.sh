#!/bin/bash
source "$CONFIG_DIR/plugins/icon_map.sh"   # __icon_map が icon_result を返す

LOCK=/tmp/sbar_space_update.lock
if [ -e "$LOCK" ] && [ $(( $(date +%s) - $(stat -f %m "$LOCK") )) -lt 1 ]; then
  exit 0
fi
touch "$LOCK"
sleep 0.2   # アニメーション完了待ち

windows=$(yabai -m query --windows 2>/dev/null)
[ -z "$windows" ] && { rm -f "$LOCK"; exit 0; }

args=()
for sid in 1 2 3 4 5 6 7; do
  apps=$(echo "$windows" | jq -r --argjson s "$sid" \
    '[.[] | select(.space == $s and ."is-minimized" == false and ."is-hidden" == false) | .app] | unique | .[]')
  icons=""
  while IFS= read -r app; do
    [ -z "$app" ] && continue
    __icon_map "$app"
    icons+="$icon_result "
  done <<< "$apps"
  [ -z "$icons" ] && icons="—"
  args+=(--set space.$sid label="$icons")
done

sketchybar "${args[@]}"
rm -f "$LOCK"
