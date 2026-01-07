{ config, pkgs, inputs, ... }:

{
	imports = [
		./hardware-configuration.nix
	];

	boot.loader.systemd-boot.enable = true;
	boot.loader.efi.canTouchEfiVariables = true;

	hardware = {
		graphics.enable = true;
	};

	users.users.kani = {
		isNormalUser = true;
		description = "kani";
		extraGroups = [ "networkmanager" "wheel" ];
		shell = pkgs.zsh;
	};
}
