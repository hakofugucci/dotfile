{ pkgs, ... }:
{
  imports = [
    ./default.nix
    ./rice.nix
    ./fonts.nix
  ];
  programs.nix-index-database.comma.enable = true;
  home.username = "hakof";
  home.homeDirectory = "/home/hakof";
  services.mako = {
    enable = true;
    settings = {
      default-timeout = 5000;
      ignore-timeout = true;
    };
  };
  home.packages = with pkgs; [
    brightnessctl
    fuzzel
    grim
    playerctl
    pulseaudio
    slurp
    waybar
    wl-clipboard
    bitwarden-desktop # password manager
    anki
    firefox
    age
    unzip
    adwaita-icon-theme
    pavucontrol
    helvum
    alsa-utils
    dconf
    gnome-themes-extra
    tokyonight-gtk-theme
  ];
}
