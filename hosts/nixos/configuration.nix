{
  pkgs,
  ...
}:
{
  imports = [
    ./hardware-configuration.nix 
    ./nvidia.nix
    ./sunshine.nix
    ./login.nix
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
