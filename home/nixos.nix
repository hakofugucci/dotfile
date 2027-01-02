{ pkgs, ... }:
{
  imports = [
    ./default.nix
    ./fonts.nix
    ./music.nix
  ];
  programs.nix-index-database.comma.enable = true;
  home.packages = with pkgs; [
    brightnessctl
    grim
    playerctl
    slurp
    wl-clipboard
    anki
    firefox
    age
    unzip
    adwaita-icon-theme
    pavucontrol
    dconf
    gnome-themes-extra
  ];
}
