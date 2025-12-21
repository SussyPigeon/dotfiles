{ config, pkgs, ... }:

{
	environment.systemPackages = with pkgs; [
		vim
		wget
		curl
		git
		kitty
	];

	programs.nix-ld.enable = true;
	programs.nix-ld.libraries = with pkgs; [
		gcc
		nodejs
		unzip
	];
}
