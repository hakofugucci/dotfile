#!/bin/bash
source "$CONFIG_DIR/plugins/icon_map.sh"   # __icon_map が icon_result を返す

LOCK=/tmp/sbar_space_update.lock
if [ -e "$LOCK" ] && [ $(( $(date +%s) - $(stat -f %m "$LOCK") )) -lt 1 ]; then
  exit 0
fi
touch "$LOCK"

args=()
for sid in 1 2 3 4 5 6 7; do
  apps=$(/run/current-system/sw/bin/aerospace list-windows --workspace "$sid" --format '%{app-name}' 2>/dev/null | sort -u)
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
