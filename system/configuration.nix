# system/configuration.nix
{ config, pkgs, ... }:

{
  imports = [
    # Pulls in all the necessary settings for the RPi 4 family (incl. CM4)
    (pkgs.nixos-hardware.nixosModules.raspberry-pi "4")
  ];

  # Bootloader settings for Raspberry Pi
  boot.loader.grub.enable = false;
  boot.loader.generic-extlinux-compatible.enable = true;

  # Set your timezone and locale
  time.timeZone = "America/Detroit";
  i18n.defaultLocale = "en_US.UTF-8";

  # --- ROBUST NETWORKING ---
  networking.networkmanager.enable = true;
  services.modem-manager.enable = true;

  # --- USERS & HOME MANAGER ---
  users.users.YOUR_USERNAME = {
    isNormalUser = true;
    # Groups for admin, networking, 4G modem, and video hardware access
    extraGroups = [ "wheel" "networkmanager" "adbusers" "video" ]; 
    # For a pain-free first boot, generate and paste your password hash here
    # Run: mkpasswd -m sha-512
    initialHashedPassword = "PASTE_YOUR_GENERATED_HASH_HERE";
  };
  
  home-manager.users.YOUR_USERNAME = import ./home.nix;
  security.sudo.wheelNeedsPassword = false;

  # --- GRAPHICAL DESKTOP ENVIRONMENT ---
  services.xserver.enable = true;
  services.xserver.desktopManager.xfce.enable = true;
  services.xserver.displayManager.lightdm.enable = true;
  
  sound.enable = true;
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    pulse.enable = true;
    jack.enable = true;
  };

  fonts.packages = with pkgs; [
    noto-fonts
    noto-fonts-cjk
    noto-fonts-emoji
    liberation_font
    font-awesome
  ];

  services.xserver.libinput.enable = true;

      # ClockworkPi uConsole Gamepad/Keyboard
    ATTRS{idVendor}=="3141", ATTRS{idProduct}=="0008", ENV{ID_INPUT_KEYBOARD}="1"
  '';

  # - core 
  environment.systemPackages = with pkgs; [
    git
    wget
    curl
    htop
    micro
    usbutils
    usb_modeswitch
    firefox
    pavucontrol
  ];

  # uConsole screen settings
  boot.kernelParams = [ "video=DSI-1:800x480@60" ];

  # Enable zsh so Home Manager can configure it
  programs.zsh.enable = true; 

  system.stateVersion = "24.05";
}