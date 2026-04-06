{ config, pkgs, inputs, ... }:

{
	home.packages = with pkgs; [
		catppuccin
	];

	imports = [
	];
}
