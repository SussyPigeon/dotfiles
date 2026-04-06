{ config, pkgs, ... }:

{
	programs.fastfetch = {
		enable = true;
		settings = {
			logo = {
				source = "${./fastfetch_logo.png}";
				type = "kitty";
				width = 20;
			};
			display.separator = " ";
			modules = [
				"break"
				{ type = "title"; key = " "; keyColor = "blue";}
				{ type = "custom"; format = "╭───────────────────────────────╮"; outputColor = "white";}
				{ type = "os"; key = " "; keyColor = "magenta";}
				{ type = "wm"; key = " "; keyColor = "blue";}
				{ type = "shell"; key = " "; keyColor = "yellow";}
				{ type = "terminal"; key = " "; keyColor = "cyan";}
				{ type = "uptime"; key = " 󰔚"; keyColor = "green";}
				{ type = "custom"; format = "╰───────────── {#31} {#32} {#33} {#34} {#35} {#36} {#37} {#38} ─╯"; outputColor = "white";}
			];
		};
	};
}
