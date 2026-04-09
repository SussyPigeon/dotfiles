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
