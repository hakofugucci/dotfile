{ pkgs, ... }:
{
  imports = [
    ./default.nix
    ./rice.nix
    ./fonts.nix
    ./rofi.nix
    ./notification.nix
    ./theme.nix
  ];
  programs.nix-index-database.comma.enable = true;
  home.username = "hakof";
  home.homeDirectory = "/home/hakof";
  home.packages = with pkgs; [
    brightnessctl
    fuzzel
    grim
    playerctl
    slurp
    waybar
    wl-clipboard
    anki
    firefox
    age
    unzip
    adwaita-icon-theme
    pavucontrol
    dconf
    gnome-themes-extra
    awww
  ];
}
