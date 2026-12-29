{ pkgs, ... }:
{
  programs.rofi = {
    enable = true;
    package = pkgs.rofi;
    plugins = with pkgs; [
      rofi-calc
    ];
  };
  home.packages = with pkgs; [
    rofi-rbw-wayland
    rofi-bluetooth
    rofi-power-menu
    rofi-systemd
  ];
}
