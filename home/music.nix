{ config, ... }:
let
  port = { hakof = 6600; hypr = 6601; niri = 6602; }.${config.home.username};
in
{
  services.mpd = {
    enable = true;
    musicDirectory = "/srv/shared/music";
    network.port = port;
    extraConfig = ''
      auto_update "yes"
      audio_output {
        type "pipewire"
        name "PipeWire"
      }
    '';
  };
  services.mpd-mpris = {
    enable = true;
    settings.port = port;
  };
  programs.rmpc = {
    enable = true;
    config = ''(address: "127.0.0.1:${toString port}")'';
  };
  programs.cava.enable = true;
}
