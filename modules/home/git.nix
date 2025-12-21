{ config, pkgs, ... }:

{
	programs.git = {
		enable = true;
		settings = {
			user = {
				name = "SussyPigeon";
				email = "code@andy-lin.simplelogin.com";
				signingkey = "~/.ssh/github_signing.pub";
			};

			commit.gpgsign = true;
			gpg.format="ssh";

			push.default = "simple";
			core.editor = "nvim";
			init.defaultBranch = "main";
		};
	};
}
