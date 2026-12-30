{ pkgs, config, lib, ... }:
{
  programs = {
    fzf = {
      enable = true;
      defaultCommand = "fd --type f --hidden --follow --exclude .git";
      fileWidget.command = "fd --type f --hidden --follow --exclude .git";
      changeDirWidget.command = "fd --type d --hidden --follow --exclude .git";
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
      themes.tokyonight = {
        src = pkgs.vimPlugins.tokyonight-nvim;
        file = "extras/sublime/tokyonight_night.tmTheme";
      };
      config = {
        style = "numbers,changes,header";
      };
    };

    eza = {
      enable = true;
      theme = "${config.home.homeDirectory}/.local/state/theme/eza.yml";

    };

    ripgrep = {
      enable = true;
      arguments = [ "--smart-case" ];
    };

    btop = {
      enable = true;
      settings = {
        color_theme = "${config.home.homeDirectory}/.local/state/theme/btop.theme";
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
  home.sessionVariables.LG_CONFIG_FILE = "${config.xdg.configHome}/lazygit/config.yml,${config.home.homeDirectory}/.local/state/theme/lazygit.yml";
  xdg.configFile."yazi/theme.toml" = lib.mkIf pkgs.stdenv.hostPlatform.isLinux {
    source = config.lib.file.mkOutOfStoreSymlink
      "${config.home.homeDirectory}/.local/state/theme/yazi.toml";
  };
}
