{ config, pkgs, ... }:

{
  imports = [
    ./hardware-configuration.nix
    ./disko.nix
    ../../modules/core/cachix.nix
  ];

  networking.hostName = "teaparty";
  networking.networkmanager.enable = true;

  time.timeZone = "UTC"; 
  i18n.defaultLocale = "en_US.UTF-8";

  users.users.lilly = {
    isNormalUser = true;
    initialPassword = "lilly";
    description = "Lilly";
    extraGroups = [ "networkmanager" "wheel" "video" "audio" ];
  };

  # Pipewire for audio
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
  };

  # Bootloader setup
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  # Enable Graphics for gaming (formerly opengl)
  hardware.graphics = {
    enable = true;
    enable32Bit = true;
  };

  # zram
  zramSwap.enable = true;

  # Enable Steam
  programs.steam = {
    enable = true;
    remotePlay.openFirewall = true;
    dedicatedServer.openFirewall = true;
  };

  # Fonts
  fonts.packages = with pkgs; [
    (nerdfonts.override { fonts = [ "FiraCode" ]; })
  ];

  environment.systemPackages = with pkgs; [
    wget
    git
    curl
    vulkan-tools
  ];

  nixpkgs.config.allowUnfree = true;
  nix.settings = {
    experimental-features = [ "nix-command" "flakes" ];
  };

  system.stateVersion = "25.11";
}
