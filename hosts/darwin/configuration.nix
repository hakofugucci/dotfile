{ pkgs, ... }:
{
  # Disable because use Determinate Nix
  nix.enable = false;
  # mac system default
  system.defaults = {
    loginwindow ={
      GuestEnabled = false;
    };
    NSGlobalDomain = {
      AppleInterfaceStyle = "Dark";
      ApplePressAndHoldEnabled = false;
      AppleShowAllExtensions = true;
      InitialKeyRepeat = 15;
      KeyRepeat = 2;
      NSAutomaticSpellingCorrectionEnabled = false;
      NSAutomaticQuoteSubstitutionEnabled = false;
      NSAutomaticDashSubstitutionEnabled = false;
      "com.apple.swipescrolldirection" = false;
      "com.apple.springing.enabled" = true;
      "com.apple.springing.delay" = 0.2;
      NSWindowShouldDragOnGesture = true;
      NSDocumentSaveNewDocumentsToCloud = false;
      PMPrintingExpandedStateForPrint = true;
      NSNavPanelExpandedStateForSaveMode = true;
    };
    dock = {
      autohide = true;
      autohide-delay = 0.0;
      magnification = true;
      mineffect = "scale";
      orientation = "left";
      show-recents = false;
      mru-spaces = false;
      tilesize = 20;
    };
    finder = {
      ShowStatusBar = true;
      AppleShowAllFiles = true;
      CreateDesktop = false;
      ShowPathbar = true;
      _FXShowPosixPathInTitle = true;
      FXPreferredViewStyle = "clmv";
      FXRemoveOldTrashItems = true;
      FXDefaultSearchScope = "SCev";
      FXEnableExtensionChangeWarning = false;
      QuitMenuItem = true;
    };
    spaces = {
      spans-displays = false;
    };
    WindowManager = {
      EnableStandardClickToShowDesktop = false;
      GloballyEnabled = false;
    };
    trackpad = {
      Clicking = true;
      Dragging = false;
      FirstClickThreshold = 1;
      SecondClickThreshold = 1;
      TrackpadRightClick = true;
      TrackpadThreeFingerDrag = true;
    };
    screencapture = {
      location = "~/Pictures/Screenshots/";
      disable-shadow = true;
      target = "clipboard";
    };
    CustomUserPreferences = {
      "com.apple.finder" = {
        NewWindowTarget = "PfHm";
      };
      "com.apple.desktopservices" = {
        DSDontWriteNetworkStores = true;
        DSDontWriteUSBStores = true;
      };
      "com.apple.CrashReporter" = {
        DialogType = "none";
      };
      "com.apple.TimeMachine" = {
        DoNotOfferNewDisksForBackup = true;
      };
    };
    controlcenter = {
      BatteryShowPercentage = true;
    };
  };

  # fonts.packages = with pkgs; [
  #   UDEV-Gothic-35NFLG
  # ];
  nixpkgs.hostPlatform = "aarch64-darwin";
  nixpkgs.overlays = [
    (final: prev: {
      ccache = prev.ccache.overrideAttrs (old: {
        doCheck = false;
        doInstallCheck = false;
      });
    })
  ];
  # INFO: Overwrite your username instead of "hakof"
  networking.hostName = "hakof"; # HostName
  networking.localHostName = "hakof"; # LocalHostName (hakof.local)
  networking.computerName = "hakof"; # visual name

  system.primaryUser = "hakof";
  system.stateVersion = 6;

  users.users.hakof.home = "/Users/hakof";

  environment.systemPath = [
    "/opt/homebrew/bin"
    "/opt/homebrew/sbin"
  ];

  services.tailscale.enable = true;

  launchd.user.agents.syncthing = {
    serviceConfig = {
      ProgramArguments = [
        "${pkgs.syncthing}/bin/syncthing"
        "--no-browser"
      ];
      KeepAlive = true;
      RunAtLoad = true;
      StandardOutPath = "/tmp/syncthing.log";
      StandardErrorPath = "/tmp/syncthing.err";
    };
  };

  environment.systemPackages = [ pkgs.syncthing ];

  # zsh integration
  programs.zsh.enable = true;

  # aerospace
  services.aerospace = {
    enable = true;
    settings = {
      config-version = 2;

      # ワークスペース変更時に SketchyBar へ通知

      exec-on-workspace-change = [
        "/bin/bash"
        "-c"
        "/run/current-system/sw/bin/sketchybar --trigger aerospace_workspace_change FOCUSED_WORKSPACE=$AEROSPACE_FOCUSED_WORKSPACE"
      ];
      mode.main.binding = {
        "alt-enter" = "exec-and-forget open -na Ghostty";
      };

      gaps = {
        inner = {
          horizontal = 10;
          vertical = 10;
        };
        outer = {
          left = 10;
          right = 10;
          top = 10;
          bottom = 40;
        };
      };

      mode.main.binding = {
        alt-h = "focus left";
        alt-j = "focus down";
        alt-k = "focus up";
        alt-l = "focus right";

        alt-shift-h = "move left";
        alt-shift-j = "move down";
        alt-shift-k = "move up";
        alt-shift-l = "move right";

        alt-1 = "workspace 1";
        alt-2 = "workspace 2";
        alt-3 = "workspace 3";
        alt-4 = "workspace 4";
        alt-5 = "workspace 5";
        alt-6 = "workspace 6";
        alt-7 = "workspace 7";

        alt-shift-1 = [ "move-node-to-workspace 1" "workspace 1" ];
        alt-shift-2 = [ "move-node-to-workspace 2" "workspace 2" ];
        alt-shift-3 = [ "move-node-to-workspace 3" "workspace 3" ];
        alt-shift-4 = [ "move-node-to-workspace 4" "workspace 4" ];
        alt-shift-5 = [ "move-node-to-workspace 5" "workspace 5" ];
        alt-shift-6 = [ "move-node-to-workspace 6" "workspace 6" ];
        alt-shift-7 = [ "move-node-to-workspace 7" "workspace 7" ];

        alt-f = "fullscreen";
        alt-space = "layout floating tiling";
      };
    };
  };

  services.sketchybar.enable = true;


  services.jankyborders = {
    enable = true;
    style = "round";
    width = 6.0;
    hidpi = true;
    active_color = "0xffbb9af7";
    inactive_color = "0xff414868";
  };

  homebrew = {
    enable = true;

    onActivation = {
      autoUpdate = true;
      upgrade = true;
      cleanup = "zap"; # INFO: package doesn't declarate will uninstall
    };

    casks = [
      "alfred"
      "anki"
      "appcleaner"
      "bitwarden"
      "blender"
      "cloudflare-warp"
      "font-sf-pro"
      "ghostty"
      "linearmouse"
      "obsidian"
      "sf-symbols"
      "slack"
      "zoom"
      "zotero"
      "discord"
      "firefox"
      "steam"
      "wallpapermachine"
      "github"
    ];

    masApps = { };
  };
}
