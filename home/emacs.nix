{ pkgs, ... }:
{
  programs.emacs = {
    enable = true;
    package = pkgs.emacs;
    extraPackages =
      epkgs: with epkgs; [
        evil
        evil-collection
        vertico
        orderless
        consult
        marginalia
        corfu
        doom-themes
        evil-org
        ligature
        vterm # not using
      ];
  };
}
