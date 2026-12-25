{
  config,
  lib,
  pkgs,
  ...
}:
let
  dotfilesDir = "${config.home.homeDirectory}/dotfile";
  platform = if pkgs.stdenv.hostPlatform.isDarwin then "darwin" else "linux";

  unitsOf =
    pkg:
    let
      root = ../${pkg};
      configDir = root + "/.config";
      excluded = [
        ".config"
        "_templates"
        ".DS_Store"
      ];
      top = builtins.attrNames (builtins.readDir root);
      inConfig = lib.optionals (builtins.pathExists configDir) (
        map (n: ".config/${n}") (builtins.attrNames (builtins.readDir configDir))
      );
    in
    (lib.subtractLists excluded top) ++ inConfig;

  linkPackage =
    pkg:
    lib.genAttrs (unitsOf pkg) (rel: {
      source = config.lib.file.mkOutOfStoreSymlink "${dotfilesDir}/${pkg}/${rel}";
    });

  links = linkPackage "common" // linkPackage platform;
in
{
  options.my.dotfiles.native = lib.mkOption {
    type = lib.types.listOf lib.types.str;
    default = [ ];
    description = "paths which manage with nix";
  };

  config = {
    home.stateVersion = "26.05";
    programs.home-manager.enable = true;
    home.file = removeAttrs links config.my.dotfiles.native;

    # 名前の打ち間違いを検出する
    assertions = map (rel: {
      assertion = links ? ${rel};
      message = "my.dotfiles.native: ${rel} not found";
    }) config.my.dotfiles.native;
  };
}
