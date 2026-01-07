{ config, pkgs, inputs, ... }:

{
	imports = [
		./hardware-configuration.nix
	];

	boot.loader.grub.enable = true;
	boot.loader.grub.device = "/dev/sda";
	boot.loader.grub.useOSProber = true;

	hardware = {
		graphics.enable = true;
	};

	users.users.birb = {
		isNormalUser = true;
		description = "birb";
		extraGroups = [ "networkmanager" "wheel" ];
		shell = pkgs.zsh;
	};
}
