{ config, lib, pkgs, ... }:
{
	programs.neovim = {
		enable = true;
	};

	home.file.".config/nvim" = {
		source = ./config;
		recursive = true;
	};
	home.file.".config/nvim/lazy-lock.json".enable = false;
}
