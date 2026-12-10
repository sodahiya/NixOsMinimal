
{ config, pkgs, ... }:

{
  home.username = "sodahiya";
  home.homeDirectory = "/home/sodahiya";

  # Keep this consistent with the Home Manager version
  # used when you first configured Home Manager.
  home.stateVersion = "25.05";

  # Git configuration
  programs.git.enable = true;

  # Bash configuration
  programs.zsh = {
    enable = true;
  };

  # User packages
  home.packages = with pkgs; [
    tree
    wget
    curl
    vim
  ];

  # Enable Home Manager
  programs.home-manager.enable = true;
}
