{
  description = "NixOS Config";


  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.05";


    nixos-wsl = {
      url = "github:nix-community/NixOS-WSL";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    home-manager = {
      url = "github:nix-community/home-manager/release-26.05";
      inputs.nixpkgs.follows = "nixpkgs";
    };


    dotfiles = {
      url = "github:Croudxd/dotfiles";
      flake = false;
    };

  };

  outputs = { self, nixpkgs, nixos-wsl, home-manager, dotfiles, ... }: {
    nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";

      specialArgs = {
        inherit dotfiles;
      };


        modules = [
          ./configuration.nix
	  nixos-wsl.nixosModules.default
	  home-manager.nixosModules.home-manager
	];
      };
    };
}
