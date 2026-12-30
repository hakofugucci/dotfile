{ pkgs, ... }:
{
  home.packages = with pkgs; [
    asciiquarium
    ccache
    cmake
    cmatrix
    duf
    dust
    figlet
    genact
    lldb
    lolcat
    ninja
    rsync
    uv
    wget
    nodejs
    terminaltexteffects
    gnumake
    python3
  ];
}
