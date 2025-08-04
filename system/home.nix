# system/home.nix
{ pkgs, ... }:

{
  # Set the state version for Home Manager
  home.stateVersion = "24.05";

  # Set your username and home directory
  home.username = "YOUR_USERNAME";
  home.homeDirectory = "/home/YOUR_USERNAME";

  # --- USER PACKAGES ---
  home.packages = with pkgs; [
    zsh
    starship
    bat
    eza
    fd
    ripgrep
  ];

  # --- SHELL & DOTFILES CONFIGURATION ---
  programs.zsh = {
    enable = true;
    shellAliases = {
      ll = "eza -l";
      la = "eza -la";
      # This alias makes updating your system super easy!
      update = "sudo nixos-rebuild switch --flake ~/nixos-config/#uconsole";
    };
    initExtra = ''
      eval "$(starship init zsh)"
    '';
  };
  
  programs.starship.enable = true;
  programs.home-manager.enable = true;
}