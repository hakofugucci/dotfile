{ pkgs, lib, ... }:
{
  users.groups.shared = { };
  users.users = lib.genAttrs [ "hakof" "hypr" "niri" ] (_: {
    isNormalUser = true;
    extraGroups = [ "wheel" "networkmanager" "video" "shared" ];
    shell = pkgs.zsh;
  });  systemd.tmpfiles.rules = [
    "d /srv/shared 2770 root shared -"
    "d /srv/shared/music 2770 root shared -"
    "a+ /srv/shared - - - - default:group:shared:rwx"
    "A+ /srv/shared/dotfile - - - - group:shared:rwX"
  ];
  programs.git.enable = true;
  programs.git.config.safe.directory = [ "/srv/shared/dotfile" ];
  programs.zsh.enable = true;
}
