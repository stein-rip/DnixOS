# flake.nix
{
  description = "Bleeding-edge NixOS config for the ClockworkPi uConsole CM4";

  inputs = {
    # NixOS Unstable is as bleeding-edge as it gets!
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    
    nixos-hardware.url = "github:NixOS/nixos-hardware";

    # Add Home Manager to manage user-specific dotfiles and packages
    home-manager = {
      url = "github:nix-community/home-manager";
      # Make sure home-manager uses the same nixpkgs as our system
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { self, nixpkgs, nixos-hardware, home-manager, ... }: {
    
    nixosConfigurations.uconsole = nixpkgs.lib.nixosSystem {
      system = "aarch64-linux";
      specialArgs = { inherit nixos-hardware; };
      modules = [
        # Import the main system configuration
        ./system/configuration.nix

        # Integrate Home Manager as a system-level module
        home-manager.nixosModules.default
      ];
    };

    # The SD image builder remains the same
    packages.aarch64-linux.sd-image = self.nixosConfigurations.uconsole.config.system.build.sdImage;
  };
}