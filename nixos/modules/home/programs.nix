{ config, pkgs, ... }:

{
	home.packages = with pkgs; [
		neovim
		lazygit

		eza
		ripgrep
		fd
		fzf
		bat
		tree

		gcc
		gnumake
		unzip
		nodejs

		lua-language-server
		nil
		nodePackages.typescript-language-server
		nodePackages.bash-language-server
		pyright

		stylua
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
