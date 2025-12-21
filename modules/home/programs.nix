{ config, pkgs, ... }:

{
	home.packages = with pkgs; [
		# neovim
		lazygit
		lua
		python314
		tree-sitter
		ripgrep

		eza
		fd
		fzf
		bat
		tree

		gcc
		gnumake
		unzip
		nodejs

		nil
		nodePackages.typescript-language-server
		nodePackages.bash-language-server
		pyright

		black
		nixpkgs-fmt
	];

	programs.lazygit = {
		enable = true;
	};

	programs.fzf = {
		enable = true;
		enableZshIntegration = true;
	};

	programs.bat = {
		enable = true;
	};
}
