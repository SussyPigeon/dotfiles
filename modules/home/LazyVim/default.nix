{ config, lib, pkgs, ... }:
{
	programs.neovim = {
		enable = true;
		defaultEditor = true;
		viAlias = true;
		vimAlias = true;

		extraPackages = with pkgs; [
			tree-sitter
			ripgrep
			fd
			fzf

			nil
			nixpkgs-fmt
		];
	};

	xdg.configFile."nvim" = {
		source = ./config;
		recursive = true;
	};

	xdg.configFile."nvim/lazy-lock.json".enable = false;
	xdg.configFile."nvim/lazyvim.json".enable = false;
}
