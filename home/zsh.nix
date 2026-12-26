{ config, pkgs, ... }:
let
  platform = if pkgs.stdenv.hostPlatform.isDarwin then "darwin" else "linux";
in
{
  my.dotfiles.native = [ ".zshrc" ".zprofile"];

  programs.zsh = {
    enable = true;
    dotDir = config.home.homeDirectory;
    initContent = builtins.readFile ../common/.zshrc;
    profileExtra = builtins.readFile (../. + "/${platform}/.zprofile");
  };
}
