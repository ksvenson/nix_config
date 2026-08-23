{ config, pkgs, ... }: {
  home.packages = with pkgs; [
    telegram-desktop
    discord
    zoom-us
    karere
    spotify
    gimp
    libreoffice
  ];

  nixpkgs.config.allowUnfreePredicate = pkg: builtins.elem (pkgs.lib.getName pkg) [
    "discord"
    "zoom"
    "spotify"
  ];
}
