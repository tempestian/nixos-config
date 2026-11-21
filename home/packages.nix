{ pkgs, ... }:

{
  home.packages = with pkgs; [
    firefox
    discord
    telegram-desktop
    mousepad
    spotify
    openanime
    qbittorrent
    unzip
    onlyoffice-desktopeditors
    antigravity-hub
    github-mcp-server
    pear-desktop
    mpv
    imv
    xarchiver
    pavucontrol
    qalculate-gtk
    wl-clipboard
    wf-recorder
    libnotify
    pv
    rsync
    kotlin
    gradle
    jdk17
  ];

  programs.java = {
    enable = true;
    package = pkgs.jdk17;
  };
}
