{ config, pkgs, inputs, ... }:

{
  imports = [
    ../../modules/home/wm/hyprland.nix
    ../../modules/home/wm/wofi.nix
    ../../modules/home/apps/gaming.nix
    ../../modules/home/apps/standard.nix
    ../../modules/home/apps/floorp.nix
    ../../modules/home/terminal/zsh.nix
  ];

  home.username = "lilly";
  home.homeDirectory = "/home/lilly";

  home.stateVersion = "25.11";

  programs.home-manager.enable = true;
}
