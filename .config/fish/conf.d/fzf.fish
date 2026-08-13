#!/usr/bin/env fish

fzf --fish | source

set -gx FZF_DEFAULT_OPTS --no-height --reverse

# https://github.com/junegunn/fzf/issues/1839
#
# Multiple ways fzf can be used:
# - Using it as a command
# - Ctrl+R # history
# - Ctrl+T # files or directories
# - Alt+C # change directory
# - cat **<Tab> # files and directories # Does not work in fish, use `Shift-Tab`: https://github.com/junegunn/fzf#fuzzy-completion-for-fish
# - cd **<Tab> # directories # Does not work in fish, use `Shift-Tab`: https://github.com/junegunn/fzf#fuzzy-completion-for-fish

set -gx FZF_CTRL_R_OPTS --no-sort

set -g fzf_fd_opts --hidden --follow --exclude .git
set -gx FZF_CTRL_T_COMMAND "fd $fzf_fd_opts"
set -gx FZF_ALT_C_COMMAND "fd --type d $fzf_fd_opts"