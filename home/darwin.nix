{ pkgs, config, ... }:
{
  imports = [ ./default.nix ];
  home.username = "hakof";
  home.homeDirectory = "/Users/hakof";
  home.stateVersion = "26.05";
  home.file.".local/state/theme".source =
    config.lib.file.mkOutOfStoreSymlink
      "${config.home.homeDirectory}/dotfile/theme/tokyonight";
  home.packages = with pkgs; [
    macism
    sketchybar-app-font
    nerd-fonts.jetbrains-mono
    udev-gothic-nf
    noto-fonts-cjk-sans
    noto-fonts-color-emoji
    noto-fonts-cjk-serif

  ];

  programs.nh = {
    enable = true;
    flake = "/Users/hakof/dotfile";
    clean.enable = true;
    clean.extraArgs = "--keep-since 7d --keep 5";
  };
}
