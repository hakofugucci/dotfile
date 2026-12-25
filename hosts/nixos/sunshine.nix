{ pkgs, ... }:
{
  services.sunshine = {
    enable = true;
    autoStart = true;
    capSysAdmin = true;
    openFirewall = false;
    package = pkgs.sunshine.override { cudaSupport = true; };
    settings = {
      capture = "wlr";
      csrf_allowed_origins = "https://100.75.176.4:47990";
      output_name = "HEADLESS-1";
    };
  };
}
