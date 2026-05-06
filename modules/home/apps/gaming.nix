{ config, pkgs, ... }:

{
  home.packages = with pkgs; [
    mangohud
    gamemode
    protonup-qt
    discord
    # Note: Steam must be enabled system-wide in NixOS for the 
    # hardware integrations to work perfectly.
  ];
}
