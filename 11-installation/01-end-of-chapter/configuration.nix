{ config, pkgs, ... }:

{
  imports = [ ./hardware-configuration.nix ];

  # Boot
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  # The kernel
  boot.kernelPackages = pkgs.linuxPackages;          # the LTS — the default value
  # boot.kernelPackages = pkgs.linuxPackages_latest; # the latest stable, for hardware too new

  # Identity
  networking.hostName = "workshop";
  networking.networkmanager.enable = true;

  # Place and language
  time.timeZone = "America/New_York";
  i18n.defaultLocale = "en_US.UTF-8";
  console.keyMap = "us";

  # You
  users.users.camille = {
    isNormalUser = true;
    description = "Camille";
    extraGroups = [ "wheel" "networkmanager" ];
  };

  # The base set of tools
  environment.systemPackages = with pkgs; [ git vim curl htop ];

  # Remote access
  services.openssh.enable = true;

  # Swap, declared: a fresh key at every boot
  swapDevices = [{
    device = "/dev/disk/by-partlabel/swap";
    randomEncryption.enable = true;
  }];

  system.stateVersion = "26.11";  # (already present) — will never change again — see the box
}
