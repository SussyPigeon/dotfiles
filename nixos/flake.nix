{
	description = "NixOS configuration";

	inputs = {
		nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
		nixpkgs-stable.url = "github:nixos/nixpkgs/nixos-25.11";

		home-manager = {
			url = "github:nix-community/home-manager/master";
			inputs.nixpkgs.follows = "nixpkgs";
		};

		quickshell = {
			url = "git+https://git.outfoxxed.me/quickshell/quickshell";
			inputs.nixpkgs.follows = "nixpkgs";
		};

		dms = {
			url = "github:AvengeMedia/DankMaterialShell/stable";
			inputs.nixpkgs.follows = "nixpkgs";
		};

		niri = {
			url = "github:sodiboo/niri-flake";
			inputs.nixpkgs.follows = "nixpkgs";
		};
	};

	outputs = { self, nixpkgs, home-manager, ...} @ inputs: let
		system = "x86_64-linux";
		user = "birb";
		repoPath = "/home/${user}/dotfiles/nixos/";
	in {
		nixosConfigurations = {
			birb = nixpkgs.lib.nixosSystem {
				inherit system;
				specialArgs = { inherit self inputs user repoPath; };
				modules = [
					./hosts/birb
					./modules/system

					home-manager.nixosModules.home-manager
					{
						home-manager = {
							useGlobalPkgs = true;
							useUserPackages = true;
							extraSpecialArgs = { inherit self inputs user repoPath; };
							users.birb = import ./modules/home;
						};
					}
				];
			};
		};
	};
}
