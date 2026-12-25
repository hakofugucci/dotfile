{ inputs, pkgs, ... }: {
  environment.systemPackages = [
    inputs.dms.packages.${pkgs.stdenv.hostPlatform.system}.default
  ];
}
