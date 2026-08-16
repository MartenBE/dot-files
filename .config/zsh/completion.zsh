#!/usr/bin/env zsh

# https://thevaluable.dev/zsh-completion-guide-examples/
# https://zsh.sourceforge.io/Doc/Release/Completion-System.html

zmodload zsh/complist # Add support for menu-select.
autoload -Uz compinit
compinit

# Ctrl-Space to complete the current word.
bindkey '^@' complete-word

# Put together: suppose you have `report.txt,` `report.md`, and `readme.md` and
# type `cat r` then Tab. With stock defaults, the first Tab silently inserts the
# common prefix `re`, a second Tab lists the three files, and further Tabs just
# re-list. With this config, the first Tab inserts `re` and immediately lists
# all three (that's `AUTO_LIST` plus no `LIST_AMBIGUOUS`), and the next Tab
# drops you into the highlighted interactive menu (that's `menu select`), where
# arrow keys move the selection and Enter accepts it.
# Net effect: lists appear as early as possible, and once one is up you
# arrow-key to the match instead of typing more or cycling blindly.

# Automatically list choices on an ambiguous completion.
setopt AUTO_LIST

# Disabled: This option works when AUTO_LIST or BASH_AUTO_LIST is also set. If
# there is an unambiguous prefix to insert on the command line, that is done
# without a completion list being displayed; in other words, auto-listing
# behaviour only takes place when nothing would be inserted.
unsetopt LIST_AMBIGUOUS

# Menu for completion.
# `man zshmodules` > "THE ZSH/COMPLIST MODULE" > "menu selection"
zstyle ':completion:*' menu select

# Also allow Shift-Tab to reverse menu completion.
bindkey -M menuselect '^[[Z' reverse-menu-complete

# Exit menu with Escape. "^G" is the default.
#
# KEYTIMEOUT: The time the shell waits, in hundredths of seconds, for
# another key to be pressed when reading bound multi-character sequences.
# Otherwise there is a small bit of delay due to waiting for the next key to
# arrive after Escape in multi-key escape sequences.
export KEYTIMEOUT=5
bindkey -M menuselect "^[" send-break

# Exit menu with Ctrl-E, just like in NeoVim.
bindkey -M menuselect '^E' send-break

# Enable caching.
zstyle ':completion:*' use-cache on
zstyle ':completion:*' cache-path "${XDG_CACHE_HOME}/zsh/.zcompcache"

# Also autocomplete hidden files.
setopt globdots
_comp_options+=(globdots)

# zstyle ':completion:<function>:<completer>:<command>:<argument>:<tag>' variable value
#
#   - `completion`: String acting as a namespace, to avoid pattern collisions with other scripts also using zstyle.
#   - `<function>`: Apply the style to the completion of an external function or widget.
#   - `<completer>`: Apply the style to a specific completer. We need to drop the underscore from the completer’s name here.
#   - `<command>`: Apply the style to a specific command, like cd, rm, or sed for example.
#   - `<argument>`: Apply the style to the nth option or the nth argument. It’s not available for many styles.
#   - `<tag>`: Apply the style to a specific tag.

# Define allowed completers and their order.
builtin zstyle ':completion:*' completer \
    _complete \
    _extensions \
    _approximate

# Max errors allowed for _approximate.
zstyle ':completion:*' max-errors 2

# Set colors for completion.
if [ -n "${LS_COLORS}" ]
then
    zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"
fi

# Group entries in completion menu. Without this style, all the group descriptions will be at the top and the matches at the bottom.
zstyle ':completion:*' group-name ''

# Format group headers.
completion_color_format() {
    local hex_color="${1}"
    local text="${2}"
    local rgb_color=$(hex_to_xterm "${hex_color}")
    local esc_start=$(printf '\033[38;2;%sm' "${rgb_color}")
    local esc_end=$(printf '\033[0m')

    reply=("%{${esc_start}%}${text}%{${esc_end}%}")
}
if [[ "${TERMINAL_COLOR_THEME}" == "light" ]]; then
    zstyle -e ':completion:*' format 'completion_color_format "${LIGHT_SUGGESTION}" "--- %d ---"'
    zstyle -e ':completion:*:*:*:*:corrections' format 'completion_color_format "${LIGHT_ERROR}" "--- %d  (errors: %e) ---"'
    zstyle -e ':completion:*:*:*:*:warnings' format 'completion_color_format "${LIGHT_ERROR}" "󰦀 No matches found."'
else
    zstyle -e ':completion:*' format 'completion_color_format "${DARK_SUGGESTION}" "--- %d ---"'
    zstyle -e ':completion:*:*:*:*:corrections' format 'completion_color_format "${DARK_ERROR}" "--- %d  (errors: %e) ---"'
    zstyle -e ':completion:*:*:*:*:warnings' format 'completion_color_format "${DARK_ERROR}" "󰦀 No matches found."'
fi

# Add descriptive hints to completion options.
zstyle ':completion:*' auto-description 'specify: %d'

# Show prompt if list larger than screen.
zstyle ':completion:*' list-prompt '--- more ---'

# `//` should be treated as `/`.
zstyle ':completion:*' squeeze-slashes true

# Prefer completing for an option instead of a directory stack.
zstyle ':completion:*' complete-options true

# Sort directories first.
zstyle ':completion:*' list-dirs-first true

# Many commands show descriptions for options.
zstyle ':completion:*' verbose true

# Sort in columns, not in rows.
zstyle ':completion:*' list-rows-first false
