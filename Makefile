STOW := nvim zsh hyprland ghossty linux
STOW_NOFOLD := tmux

.PHONY: ${STOW} ${STOW_NOFOLD}

$(STOW):
	stow -nv $@

$(STOW_NOFOLD):
	stow --no-folding -nv $@
