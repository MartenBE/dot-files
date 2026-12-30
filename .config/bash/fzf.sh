#!/usr/bin/env bash

eval "$(fzf --bash)"

# The colors follow the terminal's light/dark theme: colors.sh adds them.
FZF_DEFAULT_OPTS_WITHOUT_COLORS="--no-height --reverse"
export FZF_DEFAULT_OPTS="${FZF_DEFAULT_OPTS_WITHOUT_COLORS}"

# https://github.com/junegunn/fzf/issues/1839
#
# Multiple definitions of command:
# - Using it as a command
# - Ctrl+R # search command history.
# - Ctrl+T # drop a file path into your command.
# - Alt+C # jump into any folder below.
# - cat **<Tab> # files and directories
# - cd **<Tab> # directories

FZF_FD_OPTS="--hidden --follow --exclude .git"
# export FZF_DEFAULT_COMMAND= `| fzf` can also work on a list of strings that aren't files
export FZF_CTRL_T_COMMAND="fd ${FZF_FD_OPTS}"
export FZF_ALT_C_COMMAND="fd --type d ${FZF_FD_OPTS}"

_fzf_compgen_path() {
    # `${FZF_FD_OPTS}` unquoted on purpose so it is split into separate options.
    fd ${FZF_FD_OPTS} . "${1}"
}

_fzf_compgen_dir() {
    fd --type d ${FZF_FD_OPTS} . "${1}"
}

export FZF_CTRL_R_OPTS="--no-sort"

# flyline key bind Ctrl+r 'always=runBashCommand(__fzf_history__)' # or runBashCommand(__fzf_history__)+submitOrNewline
# flyline key bind Ctrl+t 'always=runBashCommand(fzf-file-widget)'
# flyline key bind Alt+c  'always=runBashCommand(flyline_fzf_cd)+submitOrNewline'

# Do not take over keybinds from atuin.
export FZF_CTRL_R_COMMAND=""
export FZF_CTRL_T_COMMAND=""
export FZF_ALT_C_COMMAND=""

