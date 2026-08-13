#!/usr/bin/env fish

# Exit the completion menu with Ctrl-E too, mirroring NeoVim — but only
# while the pager is actually open, since Ctrl-E is also fish's normal
# "go to end of line" binding and that must keep working everywhere else.
function __fish_ctrl_e_cancel_pager_or_eol --description 'Ctrl-E: cancel the completion pager if open, else end-of-line'
    if commandline --paging-mode
        commandline -f cancel
    else
        commandline -f end-of-line
    end
end
bind ctrl-e __fish_ctrl_e_cancel_pager_or_eol

# Ctrl-Space to trigger completion for the current word.
bind ctrl-space complete
