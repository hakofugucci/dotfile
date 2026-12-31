{ config, ... }:
{
  services.mako = {
    enable = false;
    settings = {
      default-timeout = 5000;
      ignore-timeout = true;
    };
  };

  services.swaync = {
    enable = true;
    settings = {
      positionX = "right";
      positionY = "top";
      control-center-margin-top = 12;
      control-center-margin-right = 12;
      notification-window-width = 360;
      control-center-width = 380;
      widgets = [
        "title"
        "dnd"
        "notifications"
      ];
      widget-config = {
        title = {
          text = "Notifications";
          clear-all-button = true;
          button-text = "Clear";
        };
        dnd = {
          text = "Do Not Disturb";
        };
      };
    };
    style = ''
      @import url("file://${config.home.homeDirectory}/.local/state/theme/gtk4.css");

      * {
        font-family: "UDEV Gothic 35NF";
        font-size: 13px;
      }
      .control-center {
        border-radius: 12px;
        border: 1px solid @accent_color;
      }
      .notification {
        border-radius: 12px;
      }
    '';
  };
}
