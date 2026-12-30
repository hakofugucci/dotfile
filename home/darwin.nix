{ pkgs, ... }:
{
  imports = [
    ./darwin.nix
  ];
  home.username = "hakof";
  home.homeDirectory = "/Users/hakof";

  home.packages = with pkgs; [
    macism
    sketchybar-app-font
    nerd-fonts.jetbrains-mono
    udev-gothic-nf
    noto-fonts-cjk-sans
    noto-fonts-color-emoji
    noto-fonts-cjk-serif

  ];
}
