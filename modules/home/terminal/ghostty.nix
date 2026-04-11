{ config, pkgs, ... }:

{
	programs.ghostty = {
		enable = true;
		enableZshIntegration = true;
		settings = {
			background-opacity = 0.75;
			background-blur = true;
			theme = "dankcolors";
		};
	};
}
