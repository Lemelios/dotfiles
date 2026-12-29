{ lib, pkgs, config, ... } :

{
  imports = [
    ./networking.nix
    ./bluetooth.nix
    ./git.nix
		./ssh.nix
    ./networkPkgs.nix
  ];
}
