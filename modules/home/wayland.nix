{ config, pkgs, inputs, ... }:

{
	home.packages = with pkgs; [
		catppuccin
	];

	imports = [
		inputs.niri.homeModules.niri

		inputs.dms.homeModules.dank-material-shell
		inputs.dms.homeModules.niri
	];

	programs.dank-material-shell = {
		enable = true;
		niri = {
			enableSpawn = true;
		};
	};
}
