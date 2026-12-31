{ pkgs, ... }:
{
  imports = [
    ../nixos.nix
    ../rice.nix
    ../rofi.nix
    ../notification.nix
    ../theme.nix
  ];
  home.packages = with pkgs; [ waybar fuzzel awww ];
}
