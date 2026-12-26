{
  my.dotfiles.native = [ ".config/git" ];

  programs.git = {
    enable = true;
    lfs.enable = true;
    includes = [ { path = "~/.gitconfig.local"; } ];
    settings = {
      pull.rebase = true;
      rebase = {
        autoStash = true;
        autoSquash = true;
      };
      push.autoSetupRemote = true;
      fetch.prune = true;
      merge.conflictStyle = "zdiff3";
      diff.algorithm = "histogram";
      rerere.enabled = true;
      branch.sort = "-committerdate";
      init.defaultBranch = "main";
      commit = {
        template = "~/.config/git/commit-template";
        verbose = true;
      };
      "branch \"main\"".mergeOptions = "--no-ff";
    };
  };

  xdg.configFile."git/commit-template".source =
    ../common/.config/git/commit-template;
}
