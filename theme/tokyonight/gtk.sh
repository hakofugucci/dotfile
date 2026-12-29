#!/usr/bin/env bash
set -euo pipefail

profile="${1:-}"
gtk3="$HOME/.config/gtk-3.0/gtk.css"
gtk4="$HOME/.config/gtk-4.0/gtk.css"
state_dir="$HOME/.local/state/theme"

mkdir -p "$HOME/.config/gtk-3.0" "$HOME/.config/gtk-4.0" "$state_dir"

if [ "$profile" = "niri-dms" ]; then
  # 退避していた DMS 用の gtk.css があれば戻す
  [ -f "$state_dir/dms-gtk3.css" ] && cp "$state_dir/dms-gtk3.css" "$gtk3"
  [ -f "$state_dir/dms-gtk4.css" ] && cp "$state_dir/dms-gtk4.css" "$gtk4"
else
  # @import 以外（= DMS が書き出した内容）なら退避する
  if [ -f "$gtk3" ] && ! grep -q ".local/state/theme/gtk3.css" "$gtk3"; then
    cp "$gtk3" "$state_dir/dms-gtk3.css"
  fi
  if [ -f "$gtk4" ] && ! grep -q ".local/state/theme/gtk4.css" "$gtk4"; then
    cp "$gtk4" "$state_dir/dms-gtk4.css"
  fi

  printf '@import url("file://%s/.local/state/theme/gtk3.css");\n' "$HOME" > "$gtk3"
  printf '@import url("file://%s/.local/state/theme/gtk4.css");\n' "$HOME" > "$gtk4"
fi

# swaync が起動していれば CSS を即時リロード
command -v swaync-client >/dev/null && swaync-client --reload-css || true
