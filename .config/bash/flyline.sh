# Based on https://github.com/HalFrgrd/flyline/issues/906 .
edit_command_line() {
    local tmp new_line editor
    editor=${VISUAL:-${EDITOR}} # prefer VISUAL, then EDITOR
    editor=${editor:-vi} # last resort: vi
    
    tmp=$(mktemp --suffix=.sh)
    printf '%s\n' "${READLINE_LINE}" > "${tmp}"

    # `${editor}` unquoted on purpose so values like "code --wait" work.
    if ${editor} "${tmp}" </dev/tty >/dev/tty; then
        new_line=$(<"${tmp}")   # Also strips the trailing `\n`.

        READLINE_LINE=${new_line}
        READLINE_POINT=${#new_line} # Set cursor at the end of the line.
        READLINE_MARK=${#new_line} # Setting the mark to the same spot means there's no leftover selection.
    fi
    rm -f "${tmp}"
}

# TODO: flyline key bind Ctrl+x+e 'always=runBashCommand(edit_command_line)'

flyline --set-newline-marker $'\e[0;31m[no newline]\e[0m'
flyline editor --show-inline-history-metadata false
flyline history --backend bash
flyline mouse --mode disabled
flyline set-cursor --backend terminal
flyline suggestions set-fuzzy-mode none
flyline --send-shell-integration-codes full

flyline key remap Ctrl+p Up
flyline key remap Ctrl+n Down
flyline key remap Alt+h Left
flyline key remap Alt+l Right
flyline key bind Ctrl+y tabCompletionEntrySelected=tabCompletionAcceptEntry
