{ lib, ... }:
{
  options.my.theme = lib.mkOption {
    type = lib.types.enum [ "tokyonight" ];
    default = "tokyonight";
  };
}
