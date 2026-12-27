{ pkgs, config, ... }:
let
  style = { tokyonight = "tokyonight_night"; }.${config.my.theme};
in
{
  programs.tmux = {
    enable = true;
    prefix = "C-a";
    escapeTime = 0;
    mouse = true;
    baseIndex = 1;
    focusEvents = true;
    terminal = "tmux-256color";
    plugins = [
      {
        plugin = pkgs.tmuxPlugins.prefix-highlight;
        extraConfig = ''
          source-file ${pkgs.vimPlugins.tokyonight-nvim}/extras/tmux/${style}.tmux
        '';
      }
    ];
    extraConfig = ''
      set -g allow-passthrough on
      set -as terminal-features ",xterm-ghostty:RGB"
      bind | split-window -h -c "#{pane_current_path}"
      bind - split-window -v -c "#{pane_current_path}"

      bind h select-pane -L
      bind j select-pane -D
      bind k select-pane -U
      bind l select-pane -R

      bind D split-window -h -l 40% -c "#{pane_current_path}" \; select-pane -L

      bind r source-file ~/.config/tmux/tmux.conf \; display "reloaded"

      bind -r H resize-pane -L 5
      bind -r J resize-pane -D 5
      bind -r K resize-pane -U 5
      bind -r L resize-pane -R 5
    '';
  };
}
