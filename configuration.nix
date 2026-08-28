{ config, lib, pkgs, dotfiles, ... }:

{
  wsl.enable = true;
  wsl.defaultUser = "ben";

  users.users.ben = {
    isNormalUser = true;
    description = "Ben";
    home = "/home/ben";
    extraGroups = [ "wheel" ];
  };

  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  environment.systemPackages = with pkgs; [
    git
  ];

  home-manager.extraSpecialArgs = {
    inherit dotfiles;
  };

  home-manager.users.ben = import ./home/home.nix;

  system.stateVersion = "26.05"; # Did you read the comment?
}

