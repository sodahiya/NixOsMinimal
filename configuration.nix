
{ config, pkgs, ... }:

{
  imports = [
    # Include hardware configuration generated during installation.
    ./hardware-configuration.nix
  ];

  # VirtualBox BIOS installation.
  boot.loader.grub.enable = true;
  boot.loader.grub.device = "/dev/sda1";

  networking.hostName = "nixos";
  networking.networkmanager.enable = true;

  time.timeZone = "Asia/Kolkata";

  users.users.sodahiya = {
    isNormalUser = true;

    description = "sodahiya";

    extraGroups = [
      "wheel"
      "networkmanager"
    ];

    packages = with pkgs; [
      tree
    ];
  };


  programs.firefox.enable = true;


  environment.systemPackages = with pkgs; [
    vim
    wget
  ];

  # -----------------------------------------------
  # SYSTEM VERSION
  # -----------------------------------------------

  # Preserve the version from your original installation.
  system.stateVersion = "26.05";
}
