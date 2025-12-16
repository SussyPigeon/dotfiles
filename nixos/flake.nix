{
	description = "NixOS configuration";

	inputs = {
		nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
		nixpkgs-stable.url = "github:nixos/nixpkgs/nixos-25.11";

		home-manager = {
			url = "github:nix-community/home-manager";
			inputs.nixpkgs.follows = "nixpkgs";
		};

		catppuccin.url = "github:catppuccin/nix";
	};

	outputs = { self, nixpkgs, catppuccin, home-manager, ...} @ inputs: let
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


					catppuccin.nixosModules.catppuccin
					home-manager.nixosModules.home-manager
					{
						home-manager = {
							useGlobalPkgs = true;
							useUserPackages = true;
							extraSpecialArgs = { inherit self inputs user repoPath catppuccin; };
							users.birb = import ./modules/home;
						};
					}
				];
			};
		};
	};
}
