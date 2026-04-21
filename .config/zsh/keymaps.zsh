#!/usr/bin/env zsh

# Enable C-x C-e to edit a command in $EDITOR
autoload -U edit-command-line
zle -N edit-command-line
bindkey '^xe' edit-command-line
bindkey '^x^e' edit-command-line

# Undo
bindkey '^z' undo

# Accept autosuggestions
bindkey '^[l' autosuggest-accept

# Magic key: processes wildcards, variables, !! to their expanded form. If you
# set this to ' ' (space), it will almost like it expands automatically during
# regular CLI use. Tab is default.
#
# bindkey ' ' magic-space