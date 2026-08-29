#!/usr/bin/env zsh

# Reload using following commands for a clean reload:
#   `exec zsh`    # Replace current shell, re-reads .zshenv + .zshrc.
#   `exec zsh -l` # Login shell, also re-reads .zprofile/.zlogin.

source "${HOME}/.config/zsh/env.zsh"
source "${HOME}/.config/zsh/options.zsh"
source "${HOME}/.config/zsh/functions.zsh"
source "${HOME}/.config/zsh/aliases.zsh"
source "${HOME}/.config/zsh/keymaps.zsh"
source "${HOME}/.config/zsh/completion.zsh"

source "${HOME}/.config/zsh/bat.zsh"
source "${HOME}/.config/zsh/devenv.zsh"
source "${HOME}/.config/zsh/eza.zsh"
source "${HOME}/.config/zsh/fzf.zsh"
source "${HOME}/.config/zsh/python.zsh"
source "${HOME}/.config/zsh/starship.zsh"
source "${HOME}/.config/zsh/zoxide.zsh"

# Must be last as it overrides some of the above settings.
source "${HOME}/.config/zsh/colors.zsh"
