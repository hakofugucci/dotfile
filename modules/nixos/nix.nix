{
  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];
  nixpkgs.config.allowUnfree = true;

  programs.nh = {
    enable = true;
    flake = "/home/hakof/dotfile";
    clean = {
      enable = true;
      extraArgs = "--keep-since 7d --keep 5";
    };
  };
  nix.settings.auto-optimise-store = true;
  zramSwap.enable = true;
}
