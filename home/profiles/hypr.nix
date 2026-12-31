{ pkgs, inputs, ... }:
let
  system = pkgs.stdenv.hostPlatform.system;
in
{
  imports = [ ../nixos.nix ];
  home.packages = [
    pkgs.quickshell
    inputs.tapes.packages.${system}.default
    inputs.tapes-deck.packages.${system}.default
  ];
}
