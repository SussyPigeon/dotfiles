{ config, pkgs, ... }:

{
	programs.zsh = {
		enable = true;
		enableCompletion = true;
		autosuggestion.enable = true;
		syntaxHighlighting.enable = true;

		oh-my-zsh = {
			enable = true;
			plugins = [ "git" "z" "direnv" ];
			theme = "powerlevel10k/powerlevel10k";
			custom = "$HOME/.oh-my-zsh/custom";
		};

		shellAliases = {
			cls = "clear";
			lg = "lazygit";

			ls = "eza --icons --color=always --group-directories-first";
			ll = "eza -alF --icons --color=always --group-directories-first";
			la = "eza -a --icons --color=always --group-directories-first";
			l = "eza -F --icons --color=always --group-directories-first";
			"l." = "eza -a | egrep '^\\.'";
		};

		sessionVariables = {
			EDITOR = "nvim";
		};

		initContent= ''
			# Install powerlevel10k if not present
			ZSH_CUSTOM=''${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}
			if [ ! -d "$ZSH_CUSTOM/themes/powerlevel10k" ]; then
				${pkgs.git}/bin/git clone --depth=1 https://github.com/romkatv/powerlevel10k.git "$ZSH_CUSTOM/themes/powerlevel10k" 2>/dev/null || true
			fi

			# Enable Powerlevel10k instant prompt
			if [[ -r "''${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-''${(%):-%n}.zsh" ]]; then
				source "''${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-''${(%):-%n}.zsh"
			fi

			# To customize prompt, run `p10k configure` or edit ~/.p10k.zsh
			[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

			if command -v fastfetch > /dev/null; then
				fastfetch
			fi 
		'';
	};
}
