{ config, pkgs, self, inputs, ... }:

{
	imports = [
		./shell.nix
		./git.nix
		./programs.nix
		./wayland.nix
		./LazyVim
	];

	home.username = "birb";
	home.homeDirectory = "/home/birb";
	home.stateVersion = "25.11";

	programs.home-manager.enable = true;
}
