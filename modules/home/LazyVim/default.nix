{ config, lib, pkgs, ... }:
{
	programs.neovim = {
		enable = true;
		defaultEditor = true;
		viAlias = true;
		vimAlias = true;

		extraPackages = with pkgs; [
			ripgrep
			fd
			fzf

			nil
			nixpkgs-fmt
		];

		# to adopt the new default behavior warning:
		withPython3 = false;
		withRuby = false;
	};

	xdg.configFile."nvim" = {
		source = ./config;
		recursive = true;
	};

	xdg.configFile."nvim/lazy-lock.json".enable = false;
	xdg.configFile."nvim/lazyvim.json".enable = false;
}
