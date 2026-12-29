{ config, pkgs, lib, ... }:
let
  platform = if pkgs.stdenv.hostPlatform.isDarwin then "darwin" else "nixos";
  nhOs = if pkgs.stdenv.hostPlatform.isDarwin then "darwin" else "os";
  useFsh = false;
in
{
  programs = {
    zsh = {
      enable = true;
      dotDir = config.home.homeDirectory;
      initContent = lib.mkMerge [
        (builtins.readFile ./zshconfig/function.zsh)
        (builtins.readFile ./zshconfig/keybinds.zsh)
        (lib.mkIf useFsh (lib.mkOrder 1500 ''
          source ${pkgs.zsh-fast-syntax-highlighting}/share/zsh/plugins/fast-syntax-highlighting/fast-syntax-highlighting.plugin.zsh
        ''))
        (lib.mkOrder 1000 ''
          [[ -r ~/.local/state/theme/fzf.sh ]] && source ~/.local/state/theme/fzf.sh
          [[ -r ~/.local/state/theme/zsh.sh ]] && source ~/.local/state/theme/zsh.sh
          [[ -r ~/.local/state/theme/starship.toml ]] && export STARSHIP_CONFIG=~/.local/state/theme/starship.toml
          [[ -r ~/.local/state/theme/bat.sh ]] && source ~/.local/state/theme/bat.sh
        '')
      ];

      profileExtra = builtins.readFile ./zshconfig/${platform}.zsh;
      shellAliases = {
        vi = "nvim";
        vim = "nvim";
        v = "nvim";

        ls = "eza --icons=auto";
        la = "eza -a --icons=auto";
        ll = "eza -l --icons=auto --git";

        tree = "eza --tree --icons";
        cat = "bat --paging=never";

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
        ignoreAllDups = true;
        ignoreSpace = true;
        extended = true;
      };
      autocd = true;
      defaultKeymap = "emacs";

      enableCompletion = true;
      completionInit = ''
        autoload -Uz compinit
        () {
          setopt local_options extended_glob
          local dump=''${XDG_CACHE_HOME:-$HOME/.cache}/zsh/zcompdump
          mkdir -p ''${dump:h}
          if [[ ! -f $dump || -n $dump(#qN.mh+24) ]]; then
            compinit -d $dump
          else
            compinit -C -d $dump
          fi
          }
          '';

      autosuggestion = {
        enable = true;
        strategy = [ "history" "completion" ];
      };
      syntaxHighlighting.enable = !useFsh;
      setOptions = [
        "AUTO_PUSHD"
        "PUSHD_IGNORE_DUPS"
        "INTERACTIVE_COMMENTS"
        "NO_BEEP"
        "HIST_REDUCE_BLANKS"
      ];
    };
  };
  home.sessionVariables ={
    CARAPACE_BRIDGES = "zsh,fish,bash";
    EDITOR = "nvim";
    VISUAL = "nvim";
    DOTFILES = "${config.home.homeDirectory}/dotfile";
  };
  home.sessionPath = [ "$HOME/.local/bin" ];
}
