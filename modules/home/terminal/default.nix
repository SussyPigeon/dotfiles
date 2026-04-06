{ config, pkgs, ... }:

{
	imports = [
		./zsh.nix
		./ghostty.nix
		./fastfetch.nix
	];
}
