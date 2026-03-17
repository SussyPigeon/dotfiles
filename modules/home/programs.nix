{ config, pkgs, ... }:

{
	home.packages = with pkgs; [
		lazygit
		eza
		bat
		tree
		unzip
	];

	programs.lazygit = {
		enable = true;
	};

	programs.fzf = {
		enable = true;
		enableZshIntegration = true;
	};

	programs.bat = {
		enable = true;
	};
}
