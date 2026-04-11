{ config, pkgs, inputs, ... }:

{
	imports = [
		inputs.zen-browser.homeModules.beta
	];

	home.packages = with pkgs; [
		lazygit
		eza
		bat
		tree
		unzip
		inputs.tree-sitter.packages.${pkgs.system}.cli
		imagemagick
	];

	programs = {
		direnv = {
			enable = true;
			nix-direnv.enable = true;
		};

		lazygit = {
			enable = true;
		};

		fzf = {
			enable = true;
			enableZshIntegration = true;
		};

		bat = {
			enable = true;
		};

		zen-browser = {
			enable = true;
			setAsDefaultBrowser = true;
		};
	};
}
