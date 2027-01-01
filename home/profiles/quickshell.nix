{ config, pkgs, inputs, ... }:
let
  system = pkgs.stdenv.hostPlatform.system;
in
{
  imports = [ ../nixos.nix ];
  home.packages = [
    pkgs.quickshell
    inputs.tapes.packages.${system}.default
    inputs.tapes-deck.packages.${system}.default
    pkgs.caelestia-shell
    pkgs.noctalia
    pkgs.papirus-icon-theme
  ];
  home.file.".local/state/theme".source =
    config.lib.file.mkOutOfStoreSymlink
      "${config.home.homeDirectory}/dotfile/theme/tokyonight";
}
