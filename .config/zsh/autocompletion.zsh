#!/usr/bin/env zsh

# https://github.com/marlonrichert/zsh-autocomplete

zsh_autocomplete_file="/etc/profiles/per-user/${USER}/share/zsh-autocomplete/zsh-autocomplete.plugin.zsh"
if [ -e "${zsh_autocomplete_file}" ]
then
    source "${zsh_autocomplete_file}"

    # Restore the default zsh keybindings for history control.
    bindkey "^[OA" up-line-or-history
    bindkey "^[[A" up-line-or-history
    bindkey "^[OB" down-line-or-history
    bindkey "^[[B" down-line-or-history

    # Exit menu with Escape. "^G" is the default.
    #
    # KEYTIMEOUT: The time the shell waits, in hundredths of seconds, for 
    # another key to be pressed when reading bound multi-character sequences. 
    # Otherwise there is a small bit of delay due to waiting for the next key to
    # arrive after Escape in multi-key escape sequences.
    export KEYTIMEOUT=5 
    bindkey -M menuselect "^[" send-break 

    # Set colors for completion.
    if [ -n "${LS_COLORS}" ]
    then
        zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"
    fi

    # Style group headers.
    # You can see all formatting done by zsh-autocomplete with following command:
    # `zstyle -L | grep 'autocomplete:config:format'`

    # completion_color_format() {
    #     local hex_color="${1}"
    #     local text="${2}"
    #     local rgb_color=$(hex_to_xterm "${hex_color}")   
    #     local esc_start=$(printf '\033[38;2;%sm' "${rgb_color}")
    #     local esc_end=$(printf '\033[0m')
        
    #     reply=("%{${esc_start}%}${text}%{${esc_end}%}")
    # }

    # autocomplete:config:format() {
    #     completion_color_format "${SUGGESTION}" "--- %d ---"
    # }

    # zstyle -e ':completion:*:command' 'completion_color_format "${CONSTANT_OR_ENUM}" "--- %d ---"'
    # zstyle -e ':completion:*:descriptions' format autocomplete:config:format %d
    # zstyle -e ':completion:*:all-expansions' format autocomplete:config:format expansion
    # zstyle -e ':completion:*:expansions' format autocomplete:config:format:expansions
    # zstyle -e ':completion:*:warnings' format autocomplete:config:format:warnings

    # Wait with autocompletion until typing stops for a certain amount of seconds.
    zstyle ':autocomplete:*' delay 0.15  # seconds (float)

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
else
    echo "WARNING: autocomplete not found!"
fi
