{ pkgs, config, ... }:
{
  xdg.configFile."rice".source =
    config.lib.file.mkOutOfStoreSymlink
      "${config.home.homeDirectory}/dotfile/rice";   # ← 実際のリポジトリの場所に合わせる

  home.packages = [
    pkgs.gum
    pkgs.fuzzel
    pkgs.xwayland-satellite

    (pkgs.writeShellApplication {
      name = "desk";
      runtimeInputs = [ pkgs.gum ];
      text = ''
        next="''${XDG_RUNTIME_DIR:-/tmp}/desk-next"
        profile="''${1:-$(gum choose minimal-sway niri hypr)}"

        run() {
          systemd-run --user --scope --quiet --collect --unit=desk-session -- "$@" || true
          systemctl --user stop desk-session.scope 2>/dev/null || true
          sleep 1
        }

        while :; do
          rm -f "$next"
          export RICE_PROFILE="$profile"
          cfg="$HOME/.config/rice/$profile"

          case "$profile" in
            minimal-sway) run sway -c "$cfg/sway/config" || true ;;
            niri)         run niri --config "$cfg/niri/config.kdl" || true ;;
            hypr)         run Hyprland -c "$cfg/hypr/hyprland.conf" || true ;;
            *) echo "unknown profile: $profile" >&2; exit 1 ;;
          esac

          [ -f "$next" ] || break
          profile="$(cat "$next")"
        done
      '';
    })
      '';
    })
  ];
}
