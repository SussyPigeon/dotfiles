{ config, lib, pkgs, ... }:
{
	programs.neovim = {
		enable = true;
		defaultEditor = true;
		viAlias = true;
		vimAlias = true;

		extraPackages = with pkgs; [
			lua
			python314
			gcc
			gnumake
			nodejs

			tree-sitter
			ripgrep
			fd
			fzf

			nil
			nodePackages.typescript-language-server
			nodePackages.bash-language-server
			pyright
			black
			nixpkgs-fmt
		];
	};

	home.file.".config/nvim" = {
		source = ./config;
		recursive = true;
	};

	# home.file.".config/nvim/lazy-lock.json".enable = false;
	# home.file.".config/nvim/lazyvim.json".enable = false;

	home.activation.setupNeovimDirs = lib.hm.dag.entryAfter ["writeBoundary"] ''
		run rm -rf ${config.home.homeDirectory}/.config/nvim
		run mkdir -p ${config.home.homeDirectory}/.config/nvim
		run cp -r ${./config}/* ${config.home.homeDirectory}/.config/nvim
		run chmod -R u+w ${config.home.homeDirectory}/.config/nvim
	'';
}
