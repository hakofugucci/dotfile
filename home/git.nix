{ pkgs, ...}:
{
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
        verbose = true;
      };
      "branch \"main\"".mergeOptions = "--no-ff";
    };
  };
  programs.gh = {
    enable = true;
    gitCredentialHelper.enable = true;
    settings = {
      git_protocol = "ssh";
      prompt = "enabled";
      editor = "nvim";
    };
    extensions = with pkgs; [
      gh-dash
      gh-notify
    ];
  };
}
