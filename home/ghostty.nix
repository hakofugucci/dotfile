{ pkgs, ... }:
{
  programs.ghostty = {
    enable = true;
    package = if pkgs.stdenv.hostPlatform.isDarwin then null else pkgs.ghostty;
    settings = {
      config-file = "?~/.local/state/theme/ghostty";
      font-family = "UDEV Gothic 35NFLG";
      mouse-hide-while-typing = true;
      window-padding-x = 8;
      window-padding-y = 6;
      window-padding-balance = true;
      copy-on-select = "clipboard";
      confirm-close-surface = false;
      macos-titlebar-style = "hidden";
      font-size = 14;
      gtk-titlebar =false;
      window-decoration = false;
    };
  };
}
