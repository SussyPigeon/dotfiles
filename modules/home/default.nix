{ config, pkgs, self, user, inputs, ... }:

{
	imports = [
		./shell.nix
		./git.nix
		./programs.nix
		./wayland.nix
		./LazyVim
	];

	home.username = user;
	home.homeDirectory = "/home/${user}";
	home.stateVersion = "25.11";

	programs.home-manager.enable = true;
}
