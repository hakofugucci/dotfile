{ config, pkgs, inputs, ... }:
let
  system = pkgs.stdenv.hostPlatform.system;
  yami = inputs.yami.packages.${system}.default;
  run = import "${inputs.yami}/nix/runtime.nix" pkgs;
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
  ] ++ [ yami ] ++ run.base;
  fonts.fontconfig.enable = true;
  xdg.configFile."fontconfig/conf.d/50-yami-pixel.conf".source =
    "${yami}/share/yami/50-yami-pixel.conf";
  xdg.configFile."autostart/yami-shell.desktop".text = ''
    [Desktop Entry]
    Type=Application
    Name=yami
    Hidden=true
  '';
  home.file.".local/state/theme".source =
    config.lib.file.mkOutOfStoreSymlink
      "${config.home.homeDirectory}/dotfile/theme/tokyonight";
}
