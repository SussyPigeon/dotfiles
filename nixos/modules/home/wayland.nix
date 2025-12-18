{ config, pkgs, inputs, ... }:

{
	home.packages = with pkgs; [
		catppuccin
	];

	imports = [
		inputs.niri.homeModules.niri

		inputs.dms.homeModules.dankMaterialShell.default
		inputs.dms.homeModules.dankMaterialShell.niri
	];

	programs.dankMaterialShell = {
		enable = true;
		niri = {
			enableKeybinds = true;
			enableSpawn = true;
		};
	};
}
