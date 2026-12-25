# hosts/nixos/dms.nix
{ inputs, pkgs, ... }: {
  environment.systemPackages = [
    inputs.dms.packages.${pkgs.stdenv.hostPlatform.system}.default
  ];
}
