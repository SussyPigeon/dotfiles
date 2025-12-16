{ config, pkgs, self, catppuccin, ... }:

{
	imports = [
		./shell.nix
		./git.nix
		./programs.nix
		catppuccin.homeModules.catppuccin
	];

	home.username = "birb";
	home.homeDirectory = "/home/birb";
	home.stateVersion = "25.11";

	home.file.".config/nvim" = {
		source = config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/dotfiles/nvim/.config/nvim";
		recursive = true;
	};

	programs.home-manager.enable = true;
}
