{ config, pkgs, ... }:

{
	environment.systemPackages = with pkgs; [
		vim
		wget
		curl
		git
		kitty
		ghostty
	];

	programs.nix-ld.enable = true;
	programs.nix-ld.libraries = with pkgs; [
		gcc
		nodejs
		unzip
	];
}
