{ pkgs, config, ... }:
{
  xdg.configFile = {
    "niri".source =
    config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/dotfile/rice/niri-dms/niri";
    "rice".source =
    config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/dotfile/rice";
  };

  home.packages = [
    pkgs.gum
    pkgs.xwayland-satellite

    (pkgs.writeShellApplication {
      name = "desk";
      runtimeInputs = [ pkgs.gum pkgs.dconf pkgs.tmux ];
      text = ''
        next="''${XDG_RUNTIME_DIR:-/tmp}/desk-next"
        profile="''${1:-$(gum choose minimal-sway niri-unix niri-dms hypr)}"

        run() {
          systemd-run --user --scope --quiet --collect --unit=desk-session -- "$@" || true
          systemctl --user stop desk-session.scope 2>/dev/null || true
          systemctl --user stop graphical-session.target || true
          systemctl --user unset-environment WAYLAND_DISPLAY DISPLAY SWAYSOCK NIRI_SOCKET XDG_CURRENT_DESKTOP || true
          sleep 1
          pkill -x awww-daemon 2>/dev/null || true
        }

        while :; do
          rm -f "$next"
          export RICE_PROFILE="$profile"
          cfg="$HOME/.config/rice/$profile"

          case "$profile" in
            minimal-sway) theme=tokyonight ;;
            niri-unix)    theme=catppuccin ;;
            *)            theme=tokyonight ;;
          esac
          mkdir -p "$HOME/.local/state"
          ln -sfn "$HOME/dotfile/theme/$theme" "$HOME/.local/state/theme"
          tmux source-file "$HOME/.local/state/theme/tmux.conf" 2>/dev/null || true
          saved="$HOME/.local/state/wallpaper-$theme"
          if [ ! -e "$saved" ] && [ -d "$HOME/dotfile/theme/$theme/wallpapers" ]; then
            saved="$(find "$HOME/dotfile/theme/$theme/wallpapers" -type f -print -quit || true)"
          fi
          if [ -n "$saved" ] && [ -e "$saved" ]; then
            ln -sfn "$saved" "$HOME/.local/state/wallpaper"
          fi

          case "$profile" in
            minimal-sway) run sway -c "$cfg/sway/config" || true ;;
            niri-*)         run niri --config "$cfg/niri/config.kdl" || true ;;
            hypr)         run Hyprland -c "$cfg/hypr/hyprland.conf" || true ;;
            *) echo "unknown profile: $profile" >&2; exit 1 ;;
          esac

          [ -f "$next" ] || break
          profile="$(cat "$next")"
        done
      '';
    })

    (pkgs.writeShellApplication {
      name = "desk-switch";
      runtimeInputs = [ pkgs.util-linux ];
      text = ''
        target="''${1:?usage: desk-switch <minimal-sway|niri-unix|niri-dms|hypr>}"
        echo "$target" > "''${XDG_RUNTIME_DIR:-/tmp}/desk-next"

        gtk3="$HOME/.config/gtk-3.0/gtk.css"
        gtk4="$HOME/.config/gtk-4.0/gtk.css"
        state_dir="$HOME/.local/state/dms"
        mkdir -p "$HOME/.config/gtk-3.0" "$HOME/.config/gtk-4.0" "$state_dir"

        if [ "''${RICE_PROFILE:-}" = "niri-dms" ] && [ "$target" != "niri-dms" ]; then
          if [ -f "$gtk3" ]; then cp "$gtk3" "$state_dir/dms-gtk3.css"; fi
          if [ -f "$gtk4" ]; then cp "$gtk4" "$state_dir/dms-gtk4.css"; fi
        fi

        case "$target" in
          niri-dms)
            if [ -f "$state_dir/dms-gtk3.css" ]; then cp "$state_dir/dms-gtk3.css" "$gtk3"; fi
            if [ -f "$state_dir/dms-gtk4.css" ]; then cp "$state_dir/dms-gtk4.css" "$gtk4"; fi
            ;;
          *)
            printf '@import url("file://%s/.local/state/theme/gtk3.css");\n' "$HOME" > "$gtk3"
            printf '@import url("file://%s/.local/state/theme/gtk4.css");\n' "$HOME" > "$gtk4"
            ;;
        esac

        # shellcheck disable=SC2016
        setsid -f sh -c '
          case "$RICE_PROFILE" in
            minimal-sway) swaymsg "[all] kill"; sleep 2; swaymsg exit ;;
            niri-*)       niri msg action quit --skip-confirmation ;;
            hypr)         hyprctl dispatch exit ;;
          esac
        '
      '';
    })




    (pkgs.writeShellApplication {
      name = "wall";
      runtimeInputs = [ pkgs.gum pkgs.awww pkgs.findutils ];
      text = ''
        theme="$(basename "$(readlink "$HOME/.local/state/theme")")"
        dir="$HOME/dotfile/theme/$theme/wallpapers"
        pick="$(find "$dir" -maxdepth 1 -type f -printf '%f\n' | sort | gum choose || true)"
        [ -n "$pick" ] || exit 0
        full="$dir/$pick"
        ln -sfn "$full" "$HOME/.local/state/wallpaper-$theme"
        ln -sfn "$full" "$HOME/.local/state/wallpaper"

        if [ -n "''${SWAYSOCK:-}" ]; then
          swaymsg "output * bg '$full' fill"
        else
          transitions=(fade wipe wave left right top bottom grow center outer)
          t="''${transitions[RANDOM % ''${#transitions[@]}]}"
          awww img "$full" --transition-type "$t" --transition-fps 60 --transition-duration 0.7
        fi
      '';
    })
  ];
}

