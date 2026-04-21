#!/usr/bin/env zsh

setopt CORRECT # Ask to correct command if typo detected
setopt HIST_FIND_NO_DUPS # skip duplicates when searching history
setopt HIST_IGNORE_DUPS # don’t store duplicate lines
setopt HIST_IGNORE_SPACE # Ignore commands that start with a space
setopt HIST_REDUCE_BLANKS # trim superfluous spaces
setopt INC_APPEND_HISTORY # Writes each command to history immediately after execution
setopt INTERACTIVE_COMMENTS # Allow comments in interactive shell
setopt SHARE_HISTORY # Merges history between running sessions in memory