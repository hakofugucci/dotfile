{ pkgs, ... }:
{
  programs.dconf.enable = true;
  xdg.portal = {
    enable = true;
    wlr.enable = true;
    extraPortals = [ pkgs.xdg-desktop-portal-gtk ];
  };

  qt = {
    enable = true;
    style = "adwaita-dark";
  };

  programs.sway = {
    enable = true;
    wrapperFeatures.gtk = true;
    extraOptions = [ "--unsupported-gpu" ];
  };

  programs.niri.enable = true;
  programs.hyprland.enable = true;
  programs.mango.enable = true;

  programs.dux-shell = {
    enable = true;
    systemd.enable = false;
  };
  services.power-profiles-daemon.enable = true;

  security.polkit.enable = true;
  services.gnome.gnome-keyring.enable = true;
  services.gnome.gcr-ssh-agent.enable = false;

  systemd.user.targets.rice-session = {
    description = "rice compositor session";
    bindsTo = [ "graphical-session.target" ];
    wants = [ "graphical-session-pre.target" ];
    after = [ "graphical-session-pre.target" ];
  };
}
