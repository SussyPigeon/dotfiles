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

	boot.growPartition = true;
	fileSystems."/".autoResize = true;
	swapDevices = [ {
		device = "/var/lib/swapfile";
		size = 5120;
	}];

	users.users.kani = {
		isNormalUser = true;
		description = "kani";
		extraGroups = [ "networkmanager" "wheel" ];
		shell = pkgs.zsh;
	};
}
