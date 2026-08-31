if status is-interactive
	# basic configuration
	set -U fish_greeting # disable
	set -U fish_key_bindings fish_vi_key_bindings
	set -Ux EDITOR nvim

	fish_config theme choose "TokyoNight Night"

	# Homebrew
	eval "$(/opt/homebrew/bin/brew shellenv)"
	fish_add_path ~/.config/bin
	alias brew=/Users/Shared/brew.sh

	fish_add_path $HOME/.local/bin

	# shell prompt (https://starship.rs/)
	starship init fish | source

	# improved 'cd' (https://github.com/ajeetdsouza/zoxide)
	zoxide init fish | source


	alias docker=podman
end

