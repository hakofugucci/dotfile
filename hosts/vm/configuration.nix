{ config, lib, pkgs, ... }:

{
  imports =
    [
      ./hardware-configuration.nix
      ../../modules/nixos/default.nix
    ];
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  networking.hostName = "vm";
  users.users.hypr.openssh.authorizedKeys.keys =
    config.users.users.hakof.openssh.authorizedKeys.keys;
  users.users.hakof.openssh.authorizedKeys.keys = [
    "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIAE8JgE3+VS3swbZHZ05GFVt5Nstt6z1aeFe5AZ9dFCC"
  ];

  virtualisation.vmware.guest.enable = true;

  hardware.graphics = {
    enable = true;
  };

  i18n.inputMethod.fcitx5.settings.inputMethod = {
    "Groups/0"."Default Layout" = lib.mkForce "jp";
    "Groups/0/Items/0".Name = lib.mkForce "keyboard-jp";
  };

  services.udev.extraHwdb = ''mouse:usb:v0e0fp0003:name:VMware VMware Virtual USB Mouse:
  MOUSE_DPI=250@125'';
  environment.systemPackages = with pkgs; [
    git
    neovim
  ];

  system.stateVersion = "26.11";

}

