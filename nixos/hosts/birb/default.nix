{ config, pkgs, inputs, ... }:

{
	imports = [
		./hardware-configuration.nix
		inputs.dms.nixosModules.greeter
	];

	boot.loader.grub.enable = true;
	boot.loader.grub.device = "/dev/sda";
	boot.loader.grub.useOSProber = true;

	hardware = {
		graphics.enable = true;
	};
	services.xserver = {
		enable = true;
		
		xkb = {
			layout = "us";
			variant = "";
		};
	};

	services.displayManager = {
		gdm.wayland = true;
	};

	programs.niri.enable = true;
	environment.variables = {
		NIXOS_OZONE_WL = "1";
	};
	# services.greetd.enable = true;
	# services.displayManager.dms-greeter = {
	# 	enable = true;
	# 	compositor.name = "niri";
	# };

	networking.hostName = "birb";
	networking.networkmanager.enable = true;

	time.timeZone = "America/New_York";
	i18n.defaultLocale = "en_US.UTF-8";
	i18n.extraLocaleSettings = {
		LC_ADDRESS = "en_US.UTF-8";
		LC_IDENTIFICATION = "en_US.UTF-8";
		LC_MEASUREMENT = "en_US.UTF-8";
		LC_MONETARY = "en_US.UTF-8";
		LC_NAME = "en_US.UTF-8";
		LC_NUMERIC = "en_US.UTF-8";
		LC_PAPER = "en_US.UTF-8";
		LC_TELEPHONE = "en_US.UTF-8";
		LC_TIME = "en_US.UTF-8";
	};

	# fonts.packages = with pkgs; [
	# 	nerd-fonts.jetbrains-mono
	# ];

	nix.settings.experimental-features = [ "nix-command" "flakes" ];

	virtualisation.vmware.guest.enable = true;

	users.users.birb = {
		isNormalUser = true;
		description = "birb";
		extraGroups = [ "networkmanager" "wheel" ];
		shell = pkgs.zsh;
	};

	environment.systemPackages = with pkgs; [
		greetd
	];

	nixpkgs.config.allowUnfree = true;

	programs.zsh.enable = true;

	system.stateVersion = "25.11";
}
