{ config, pkgs, inputs, ... }:

{
	environment.systemPackages = with pkgs; [
		vim
		wget
		curl
		git
		kitty
		alacritty
	];

	programs.nix-ld.enable = true;
	programs.nix-ld.libraries = with pkgs; [
		gcc
		nodejs
		unzip
	];

	programs.dms-shell = {
		enable = true;

		quickshell.package = inputs.quickshell.packages.${pkgs.stdenv.hostPlatform.system}.quickshell;

		systemd = {
			enable = true;
			restartIfChanged = true;
		};

		enableDynamicTheming = true;
		enableClipboardPaste = true;
	};
}
