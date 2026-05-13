#!/usr/bin/env zsh

# https://github.com/marlonrichert/zsh-autocomplete

zsh_autocomplete_file="$(echo /nix/store/*-zsh-autocomplete-*/share/zsh-autocomplete/zsh-autocomplete.plugin.zsh)"
if [ -e "${zsh_autocomplete_file}" ]
then
    source "${zsh_autocomplete_file}"

    # # Restore the default zsh keybindings for history control.
    bindkey -M emacs "^[OA" .up-line-or-history
    bindkey -M emacs "^[[A" .up-line-or-history
    # bindkey -M emacs "^P"   .up-line-or-history # No multiline history.
    bindkey -M emacs "^[OB" .down-line-or-history
    bindkey -M emacs "^[[B" .down-line-or-history
    # Don't enable this, or you won't be able to navigate the menu.
    # bindkey -M emacs "^N"  .down-line-or-history

    # Exit menu with Escape. "^G" is the default.
    #
    # KEYTIMEOUT: The time the shell waits, in hundredths of seconds, for
    # another key to be pressed when reading bound multi-character sequences.
    # Otherwise there is a small bit of delay due to waiting for the next key to
    # arrive after Escape in multi-key escape sequences.
    export KEYTIMEOUT=5
    # Remember: no dot before send-break (thus not `.send-break`).
    bindkey -M menuselect "^[" send-break

    # Enter should always execute the command, even if a completion menu is open.
    bindkey -M menuselect "^M" .accept-line

    # Makes the arrow keys always move the cursor on the command line, even
    # when you are in the menu.
    bindkey -M menuselect "^[[D" .backward-char
    bindkey -M menuselect "^[OD" .backward-char
    bindkey -M menuselect "^[[C" .forward-char
    bindkey -M menuselect "^[OC" .forward-char

    # Makes the arrows navigate the menu when it is open, and enables
    # wrap-around.
    bindkey -M menuselect "^N" menu-complete
    bindkey -M menuselect "^P" reverse-menu-complete

    # Make Tab and ShiftTab go to the menu, otherwise it will cycle on the command line.
    bindkey "^I" menu-select
    bindkey "$terminfo[kcbt]" menu-select

    # Make Tab and Shift-Tab change the selection in the menu.
    bindkey -M menuselect "^I" menu-complete
    bindkey -M menuselect "$terminfo[kcbt]" reverse-menu-complete

    # Set colors for completion.
    if [ -n "${LS_COLORS}" ]
    then
        zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"
    fi

    # Style group headers.
    # You can see all formatting done by zsh-autocomplete with following command:
    # `zstyle -L | grep 'autocomplete:config:format'`

    export DEFAULT_HEADER_COLOR="${SUGGESTION}"

    autocomplete:config:format() {
        local hex_color text

        if [[ -n "${2}" ]]
        then
            hex_color="${1}"
            text="${2}"
        else
            hex_color="${DEFAULT_HEADER_COLOR}"  # Default color if not specified.
            text="${1}"
        fi

        local rgb_color=$(hex_to_xterm "${hex_color}")
        local esc_start=$(printf '\033[38;2;%sm' "${rgb_color}")
        local esc_end=$(printf '\033[0m')

        reply=("%{${esc_start}%}--- ${text} ---%{${esc_end}%}")
    }

    # Wait with autocompletion until typing stops for a certain amount of seconds.
    zstyle ':autocomplete:*' delay 0.5  # seconds (float)

    # More aggressive timeout for completers that are slow to respond, like _approximate.
    zstyle ':autocomplete:*' timeout 0.5 # seconds (float)

    # Define allowed completers and their order.
    builtin zstyle ':completion:*' completer \
        _complete \
        _extensions \
        _approximate

    # Show a maximum of 1/5th of the terminal lines in the completion list.
    max_lines() {
        reply=( $(( LINES / 5 )) )
    }
    zstyle -e ':autocomplete:*:*' list-lines max_lines

    # Sort in columns, not in rows.
    zstyle ':completion:*' list-rows-first false

    # Also autocomplete hidden files.
    setopt globdots
    _comp_options+=(globdots)

    # Don't add `;` after autocompleting a history line.
    zstyle ':autocomplete:*' add-semicolon no

    # Don't add a space after certain completions. This makes ^P and Tab work
    # the same way in the menu.
    zstyle ':autocomplete:*' add-space
else
    echo "WARNING: zsh-autocomplete not found!"
fi
