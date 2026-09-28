#!/usr/bin/env zsh

eval "$(fzf --zsh)"

export FZF_DEFAULT_OPTS="--no-height --reverse"

# https://github.com/junegunn/fzf/issues/1839
#
# Multiple definitions of command:
# - Using it as a command
# - Ctrl+R # search command history.
# - Ctrl+T # drop a file path into your command.
# - Alt+C # jump into any folder below.
# - cat **<Tab> # files and directories
# - cd **<Tab> # directories

FZF_FD_OPTS="--hidden --follow --exclude '.git'"
# export FZF_DEFAULT_COMMAND= `| fzf` can also work on a list of strings that aren't files

# Using `${=VAR}` to split the string into words according to https://stackoverflow.com/questions/6715388/variable-expansion-is-different-in-zsh-from-that-in-bash

export FZF_CTRL_T_COMMAND="fd ${=FZF_FD_OPTS}"
export FZF_ALT_C_COMMAND="fd --type d ${=FZF_FD_OPTS}"

_fzf_compgen_path() {
    fd ${=FZF_FD_OPTS} . "${1}"
}

_fzf_compgen_dir() {
    fd --type d ${=FZF_FD_OPTS} . "${1}"
}

export FZF_CTRL_R_OPTS="--no-sort"
