{ config, pkgs, user, inputs, ... }:

{
	imports = [
		inputs.dms.nixosModules.greeter
	];

	services.xserver = {
		enable = true;
		
		xkb = {
			layout = "us";
			variant = "";
		};
	};

	programs.niri.enable = true;
	environment.variables = {
		NIXOS_OZONE_WL = "1";
	};
	services.displayManager.dms-greeter = {
		enable = true;
		compositor.name = "niri";
		configHome = "/home/${user}/";
	};

	networking.hostName = user;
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

	environment.systemPackages = with pkgs; [
		greetd
	];

	nixpkgs.config.allowUnfree = true;

	programs.zsh.enable = true;

	system.stateVersion = "26.05";
}
