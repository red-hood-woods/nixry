{ pkgs, ... }:

{
  home.packages = with pkgs; [
    discord
    spotify
    mpv
  ];
}
