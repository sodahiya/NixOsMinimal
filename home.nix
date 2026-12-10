
{ config, pkgs, ... }:

{
  home.username = "sodahiya";
  home.homeDirectory = "/home/sodahiya";

  # Bash configuration
  programs.zsh = {
    enable = true;
  };

  # User packages
  home.packages = with pkgs; [
    tmux
  ];

  # Keep this consistent with the Home Manager version
  # used when you first configured Home Manager.
  home.stateVersion = "26.05";
}
