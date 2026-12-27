{ pkgs, config, ... }:
let
  style = { tokyonight = "tokyonight_night"; }.${config.my.theme};
in
{
  programs = {
    fzf = {
      enable = true;
      defaultCommand = "fd --type f --hidden --follow --exclude .git";
      fileWidgetCommand = "fd --type f --hidden --follow --exclude .git";
      changeDirWidgetCommand = "fd --type d --hidden --follow --exclude .git";
    };

    zoxide = {
      enable = true;
      options = [ "--cmd cd" ];
    };

    direnv = {
      enable = true;
      nix-direnv.enable = true;
    };

    bat = {
      enable = true;
      themes.${style} = {
        src = pkgs.vimPlugins.tokyonight-nvim;
        file = "extras/sublime/${style}.tmTheme";
      };
      config = {
        theme = style;
        style = "numbers,changes,header";
      };
    };

    eza = {
      enable = true;
      enableZshIntegration = false;
    };

    ripgrep = {
      enable = true;
      arguments = [ "--smart-case" ];
    };

    btop = {
      enable = true;
      settings = {
        color_theme = "tokyonight";
        vim_keys = true;
      };
    };

    jq.enable = true;
    fd.enable = true;
    lazygit.enable = true;
    carapace.enable = true;
    nix-your-shell.enable = true;
    mise.enable = true;
    yazi = {
      enable = true;
      shellWrapperName = "y";
      settings = {
        mgr = {
          show_hidden = true;
          show_symlink = true;
          sort_dir_first = true;
        };
        opener.edit = [
          { run = "nvim %s"; block = true; }
        ];
        preview = {
          image_delay = 50;
          max_width = 600;
          max_height = 900;
        };
      };
    };
    starship.enable = true;
  };
  home.sessionVariables.LG_CONFIG_FILE = "${pkgs.vimPlugins.tokyonight-nvim}/extras/lazygit/tokyonight_night.yml";
}
