{
  config,
  lib,
  pkgs,
  ...
}:
let
  dotfilesDir = "${config.home.homeDirectory}/dotfile";
  platform = if pkgs.stdenv.hostPlatform.isDarwin then "darwin" else "linux";

  mkLink = path: {
    source = config.lib.file.mkOutOfStoreSymlink "${dotfilesDir}/${path}";
  };

  entries = dir: lib.optionals (builtins.pathExists dir) (builtins.attrNames (builtins.readDir dir));

  # old(common/linux/darwin)
  linkPackage =
    pkg:
    let
      root = ../${pkg};
      excluded = [
        ".config"
        "_templates"
        ".DS_Store"
      ];
      units =
        lib.subtractLists excluded (entries root)
        ++ map (n: ".config/${n}") (entries (root + "/.config"));
    in
    lib.genAttrs units (rel: mkLink "${pkg}/${rel}");

  # new: config/<group>/<name> -> ~/.config/<name>
  linkConfig =
    group:
    lib.listToAttrs (
      map (name: {
        name = ".config/${name}";
        value = mkLink "config/${group}/${name}";
      }) (lib.subtractLists [ ".DS_Store" ] (entries (../config + "/${group}")))
    );

  links =
    linkPackage "common"
    // linkPackage platform
    // linkConfig "common"
    // lib.optionalAttrs pkgs.stdenv.hostPlatform.isLinux (linkConfig "nixos");
in
{
  options.my.dotfiles.native = lib.mkOption {
    type = lib.types.listOf lib.types.str;
    default = [ ];
    description = "paths which are managed by Nix";
  };

  config = {
    home.stateVersion = "26.05";
    programs.home-manager.enable = true;
    home.file = removeAttrs links config.my.dotfiles.native;

    # check typo
    assertions = map (rel: {
      assertion = links ? ${rel};
      message = "my.dotfiles.native: ${rel} not found";
    }) config.my.dotfiles.native;
  };
}
