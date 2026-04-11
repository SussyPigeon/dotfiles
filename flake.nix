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

		zen-browser = {
			url = "github:0xc000022070/zen-browser-flake";
			inputs = {
				nixpkgs.follows = "nixpkgs";
				home-manager.follows = "home-manager";
			};
		};

		tree-sitter = {
			url = "github:tree-sitter/tree-sitter/v0.26.8";
		};
	};

	outputs = { self, nixpkgs, home-manager, ...} @ inputs:
		let
			mkSystem = { user, system, extras ? [] }:
				nixpkgs.lib.nixosSystem {
					inherit system;
					specialArgs = { inherit self inputs user; };
					modules = [
						./hosts/common.nix
						./hosts/${user}
						./modules/system

						home-manager.nixosModules.home-manager
						{
							home-manager = {
								useGlobalPkgs = true;
								useUserPackages = true;
								extraSpecialArgs = { inherit self inputs user; };
								users.${user} = import ./modules/home;
								backupFileExtension = "backup";
							};
						}
					] ++ extras;
				};

		in {
			nixosConfigurations = {
				birb = mkSystem {
					user = "birb";
					system = "x86_64-linux";
				};
				kani = mkSystem {
					user = "kani";
					system = "aarch64-linux";
				};
			};

			devShells = nixpkgs.lib.genAttrs [ "x86_64-linux" "aarch64-linux" ] (system:
				let pkgs = nixpkgs.legacyPackages.${system}; in
				{
					default = pkgs.mkShell {
						buildInputs = with pkgs; [ nil nixpkgs-fmt lua-language-server ];
					};
				}
			);
	};
}
