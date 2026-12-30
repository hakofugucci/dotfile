{
  programs.fastfetch = {
    enable = true;
    settings = {
      "$schema" = "https://github.com";

      logo = {
        type = "auto";
        padding = {
          top = 1;
          right = 3;
        };
      };

      display = {
        separator = "  ";
        color = {
          keys = "blue";
        };
      };

      modules = [
        "title"
        "separator"
        {
          type = "os";
          key = "   OS";
        }
        {
          type = "kernel";
          key = "   Kernel";
        }
        {
          type = "uptime";
          key = "   Uptime";
        }
        {
          type = "packages";
          key = "   Packages";
        }
        {
          type = "shell";
          key = "   Shell";
        }
        {
          type = "terminal";
          key = "   Term";
        }
        {
          type = "wm";
          key = "   WM";
        }
        "break"
        {
          type = "cpu";
          key = "   CPU";
        }
        {
          type = "gpu";
          key = "   GPU";
        }
        {
          type = "memory";
          key = "   Memory";
        }
        {
          type = "disk";
          key = "   Disk";
          folders = "/";
        }
        {
          type = "localip";
          key = "   Local IP";
          compact = true;
        }
        "break"
        {
          type = "colors";
          symbol = "circle";
        }
      ];
    };
  };
}
