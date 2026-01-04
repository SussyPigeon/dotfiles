{ config, pkgs, inputs, ... }:

{
	imports = [
		./hardware-configuration.nix
		inputs.dms.nixosModules.greeter
	];

	boot.loader.systemd-boot.enable = true;
	boot.loader.efi.canTouchEfiVariables = true;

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

	networking.hostName = "kani";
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

	fonts.packages = with pkgs; [
		maple-mono.NF-CN-unhinted
	];

	nix.settings.experimental-features = [ "nix-command" "flakes" ];

	virtualisation.vmware.guest.enable = true;

	users.users.kani = {
		isNormalUser = true;
		description = "kani";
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
