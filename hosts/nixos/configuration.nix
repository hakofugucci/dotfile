{
  pkgs,
  ...
}:
{
  imports = [
    ./hardware-configuration.nix 
    ./nvidia.nix
    ./login.nix
    ./boot.nix
    ../../modules/nixos/default.nix
    ];
  services.fstrim.enable = true;

  environment.systemPackages = with pkgs; [
    git
    neovim
    pkgs.sbctl
  ];

  system.stateVersion = "26.05";
}
