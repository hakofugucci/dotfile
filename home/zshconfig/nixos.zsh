if [ -z "$WAYLAND_DISPLAY" ] && [ "$XDG_VTNR" = 1 ] && [ ! -e "$HOME/.no-desk" ]; then
  exec desk minimal-sway
fi
