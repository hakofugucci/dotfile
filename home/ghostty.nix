{ pkgs, config, ... }:
{
  programs.ghostty = {
    enable = true;
    package = if pkgs.stdenv.hostPlatform.isDarwin then null else pkgs.ghostty;
    settings = {
      theme = {
        tokyonight = "TokyoNight";
      }.${config.my.theme};
      font-family = "UDEV Gothic NFLG";
      mouse-hide-while-typing = true;
      window-padding-x = 8;
      window-padding-y = 6;
      window-padding-balance = true;
      copy-on-select = "clipboard";
      confirm-close-surface = false;
      macos-titlebar-style = "hidden";
      font-size = 14;
    };
  };
}
