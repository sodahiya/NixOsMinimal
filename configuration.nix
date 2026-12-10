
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
  };


  programs.firefox.enable = true;
  programs.zsh.enable = true;
  shell = pkgs.zsh;

  environment.systemPackages = with pkgs; [
    vim
    wget
  ];

  # Preserve the version from your original installation.
  system.stateVersion = "26.05";
}
