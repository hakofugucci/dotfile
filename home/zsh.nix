{ config, pkgs, lib, ... }:
let
  platform = if pkgs.stdenv.hostPlatform.isDarwin then "darwin" else "linux";
  nhOs = if pkgs.stdenv.hostPlatform.isDarwin then "darwin" else "os";
in
{
  my.dotfiles.native = [ ".zshrc" ".zprofile"];

  programs.zsh = {
    enable = true;
    dotDir = config.home.homeDirectory;
    initContent = builtins.readFile ../common/.zshrc;
    profileExtra = builtins.readFile (../. + "/${platform}/.zprofile");
    shellAliases = {
      vi = "nvim";
      vim = "nvim";
      v = "nvim";

      ls = "eza --icons=auto";
      la = "eza -a --icons=auto";
      ll = "eza -l --icons=auto --git";

      lg = "lazygit";
      g = "git";
      gs = "git status -sb";
      gd = "git diff";
      gl = "git log --oneline --graph --decorate";
      gsw = "git switch";

      nrs = "nh ${nhOs} switch --ask";
      nrb = "nh ${nhOs} build";
      ns = "nh search";

      c23 =
        if pkgs.stdenv.hostPlatform.isDarwin then
          let llvm = "/opt/homebrew/opt/llvm"; in
          "${llvm}/bin/clang++ -std=c++23 -stdlib=libc++ -L${llvm}/lib/c++ -Wl,-rpath,${llvm}/lib/c++ -Wall -Wextra"
        else
          "clang++ -std=c++23 -stdlib=libc++ -fuse-ld=lld -Wall -Wextra";
    };
    sessionVariables = lib.mkIf pkgs.stdenv.hostPlatform.isDarwin {
      MACOSX_DEPLOYMENT_TARGET = "27.2";
    };
    history = {
      size = 10000;
      save = 10000;
      path = "${config.home.homeDirectory}/.zsh_history";
      share = true;
      ignoreDups = true;
      ignoreSpace = true;
    };
  };
}
