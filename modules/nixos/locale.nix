{ pkgs, ... }:
{
  time.timeZone = "Asia/Tokyo";
  i18n.defaultLocale = "en_US.UTF-8";

  i18n.inputMethod = {
    enable = true;
    type = "fcitx5";
    fcitx5 = {
      settings.inputMethod = {
        "Groups/0" = {
          Name = "Default";
          "Default Layout" = "us";
          DefaultIM = "mozc";
        };
        "Groups/0/Items/0".Name = "keyboard-us";
        "Groups/0/Items/1".Name = "mozc";
        GroupsOrder."0" = "Default";
      };
      waylandFrontend = true;
      addons = with pkgs; [
        fcitx5-mozc
        fcitx5-gtk
      ];
    };
  };

  services.xserver.xkb.layout = "us";
  services.keyd = {
    enable = true;
    keyboards.capsgone.ids = [ "*" ];
    keyboards.capsgone.settings.main.capslock = "layer(control)";
  };

  console.useXkbConfig = true;

  fonts.packages = with pkgs; [
    noto-fonts-cjk-sans
    nerd-fonts.jetbrains-mono
    udev-gothic-nf
  ];
}
