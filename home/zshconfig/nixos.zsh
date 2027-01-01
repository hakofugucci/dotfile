if [ -z "$WAYLAND_DISPLAY" ] && [ "$XDG_VTNR" = 1 ] && [ ! -e "$HOME/.no-desk" ] && command -v desk >/dev/null; then
  exec desk niri-unix
fi
