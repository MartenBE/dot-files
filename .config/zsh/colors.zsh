#!/usr/bin/env zsh

# Based on https://github.com/Mofiqul/vscode.nvim/blob/main/lua/vscode/colors.lua .

### dark #######################################################################

DARK_VSC_FRONT="#d4d4d4"
DARK_VSC_BACK="#1f1f1f"

DARK_VSC_GRAY="#808080"
DARK_VSC_VIOLET="#646695"
DARK_VSC_BLUE="#569cd6"
DARK_VSC_ACCENT_BLUE="#4fc1ff"
DARK_VSC_DARK_BLUE="#223e55"
DARK_VSC_MEDIUM_BLUE="#18a2fe"
DARK_VSC_DISABLED_BLUE="#729db3"
DARK_VSC_LIGHT_BLUE="#9cdcfe"
DARK_VSC_GREEN="#6a9955"
DARK_VSC_BLUE_GREEN="#4ec9b0"
DARK_VSC_LIGHT_GREEN="#b5cea8"
DARK_VSC_RED="#f44747"
DARK_VSC_ORANGE="#ce9178"
DARK_VSC_LIGHT_RED="#d16969"
DARK_VSC_YELLOW_ORANGE="#d7ba7d"
DARK_VSC_YELLOW="#dcdcaa"
DARK_VSC_DARK_YELLOW="#ffd602"
DARK_VSC_PINK="#c586c0"

DARK_VSC_SPLIT_DARK="#444444"
DARK_VSC_SPLIT_THUMB="#424242"

DARK_VSC_SUGGESTION="#6a6a6a"

DARK_VSC_CURSOR_LIGHT="#aeafad"
DARK_VSC_SELECTION="#264f78"

DARK_VSC_TAB_OUTSIDE="#252526"
DARK_VSC_TAB_OTHER="#2d2d2d"

DARK_VSC_LEFT_MID="#373737"

DARK_VSC_UI_BLUE="#084671"

# https://github.com/sharkdp/bat/commit/25083232640dfe06334c929cb16333a9bd873195
# Mentioned here for reference, so it is easily found when I want to customize
# the colors of other tools as well to match.
# BAT_GRID_COLOR="#444444"

### light ######################################################################

LIGHT_VSC_FRONT="#343434"
LIGHT_VSC_BACK="#ffffff"

LIGHT_VSC_GRAY="#000000"
LIGHT_VSC_VIOLET="#000080"
LIGHT_VSC_BLUE="#0000ff"
LIGHT_VSC_ACCENT_BLUE="#4fc1ff"
LIGHT_VSC_DARK_BLUE="#007acc"
LIGHT_VSC_MEDIUM_BLUE="#18a2fe"
LIGHT_VSC_DISABLED_BLUE="#729db3"
LIGHT_VSC_LIGHT_BLUE="#0451a5"
LIGHT_VSC_GREEN="#008000"
LIGHT_VSC_BLUE_GREEN="#16825d"
LIGHT_VSC_LIGHT_GREEN="#098658"
LIGHT_VSC_RED="#ff0000"
LIGHT_VSC_ORANGE="#c72e0f"
LIGHT_VSC_LIGHT_RED="#a31515"
LIGHT_VSC_YELLOW_ORANGE="#800000"
LIGHT_VSC_YELLOW="#795e26"
LIGHT_VSC_PINK="#af00db"

LIGHT_VSC_SPLIT_DARK="#dddddd"
LIGHT_VSC_SPLIT_THUMB="#dfdfdf"

LIGHT_VSC_SUGGESTION="#868686"

LIGHT_VSC_CURSOR_DARK="#6f6f6f"
LIGHT_VSC_SELECTION="#add6ff"

LIGHT_VSC_TAB_OUTSIDE="#e8e8e8"
LIGHT_VSC_TAB_OTHER="#cecece"

LIGHT_VSC_LEFT_MID="#e5e5e5"

LIGHT_VSC_UI_BLUE="#084671"

### ls colors ##################################################################

# dircolors --print-ls-colors

DIRCOLORS_FILE="${HOME}/.dircolors"

if [ -r "${DIRCOLORS_FILE}" ] && command -v dircolors &> /dev/null
then
    eval "$(dircolors -b "${DIRCOLORS_FILE}")"
else
    eval "$(dircolors -b)" # Fall back to the built-in database.
fi

# # Make folders darker on GUI, but keep the default in ctrl-alt-f1 terminal.
# if [ -n "${DISPLAY}" ]; then
#     export LS_COLORS="${LS_COLORS}di=34:"
# fi

### completion #################################################################

if [ -n "${LS_COLORS}" ]
then
    zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"
fi

completion_color_format() {
    local hex_color="${1}"
    local text="${2}"
    local rgb_color=$(hex_to_xterm "${hex_color}")
    local esc_start=$(printf '\033[38;2;%sm' "${rgb_color}")
    local esc_end=$(printf '\033[0m')

    reply=("%{${esc_start}%}${text}%{${esc_end}%}")
}

update_completion_color_theme() {
    if [[ "${TERMINAL_COLOR_THEME}" == "light" ]]; then
        zstyle -e ':completion:*' format 'completion_color_format "${LIGHT_VSC_SUGGESTION}" "--- %d ---"'
        zstyle -e ':completion:*:*:*:*:corrections' format 'completion_color_format "${LIGHT_VSC_RED}" "--- %d  (errors: %e) ---"'
        zstyle -e ':completion:*:*:*:*:warnings' format 'completion_color_format "${LIGHT_VSC_RED}" "󰦀 No matches found."'
    else
        zstyle -e ':completion:*' format 'completion_color_format "${DARK_VSC_SUGGESTION}" "--- %d ---"'
        zstyle -e ':completion:*:*:*:*:corrections' format 'completion_color_format "${DARK_VSC_RED}" "--- %d  (errors: %e) ---"'
        zstyle -e ':completion:*:*:*:*:warnings' format 'completion_color_format "${DARK_VSC_RED}" "󰦀 No matches found."'
    fi
}

### highlighting ###############################################################

typeset -gA ZSH_HIGHLIGHT_STYLES
typeset -gA ZSH_HIGHLIGHT_REGEXP

ZSH_HIGHLIGHT_HIGHLIGHTERS=(main regexp)

update_syntax_highlighting_color_theme() {
    if [[ "${TERMINAL_COLOR_THEME}" == "light" ]]; then
        # https://github.com/zsh-users/zsh-syntax-highlighting/blob/master/docs/highlighters/main.md
        ZSH_HIGHLIGHT_STYLES[alias]="fg=${LIGHT_VSC_YELLOW}" # Aliases.
        ZSH_HIGHLIGHT_STYLES[arg0]="fg=${LIGHT_VSC_LIGHT_GREEN}" # A command word other than one of those enumerated above (other than a command, precommand, alias, function, or shell builtin command)..
        ZSH_HIGHLIGHT_STYLES[assign]="fg=${LIGHT_VSC_LIGHT_BLUE}" # Assign - parameter assignments (x=foo and x=( )).
        ZSH_HIGHLIGHT_STYLES[back-dollar-quoted-argument]="fg=${LIGHT_VSC_YELLOW_ORANGE}" #  Backslash escape sequences inside dollar-quoted arguments (\x in $'\x48').
        ZSH_HIGHLIGHT_STYLES[back-double-quoted-argument]="fg=${LIGHT_VSC_YELLOW_ORANGE}" #  Backslash escape sequences inside double-quoted arguments (\" in "foo\"bar").
        ZSH_HIGHLIGHT_STYLES[back-quoted-argument-delimiter]="fg=${LIGHT_VSC_PINK}" # Backtick command substitution delimiters (`).
        ZSH_HIGHLIGHT_STYLES[builtin]="fg=${LIGHT_VSC_YELLOW}" # Shell builtin commands (shift, pwd, zstyle).
        ZSH_HIGHLIGHT_STYLES[command-substitution-delimiter]="fg=${LIGHT_VSC_PINK}" # Command substitution delimiters ($( and )).
        ZSH_HIGHLIGHT_STYLES[command]="fg=${LIGHT_VSC_YELLOW}" # Commands.
        ZSH_HIGHLIGHT_STYLES[comment]="fg=${LIGHT_VSC_GREEN}" # Comments.
        ZSH_HIGHLIGHT_STYLES[dollar-double-quoted-argument]="fg=${LIGHT_VSC_BLUE}" # Parameter expansion inside double quotes ($foo inside "").
        ZSH_HIGHLIGHT_STYLES[double-hyphen-option]="fg=${LIGHT_VSC_BLUE}" # Double-hyphen options (--option).
        ZSH_HIGHLIGHT_STYLES[double-quoted-argument]="fg=${LIGHT_VSC_ORANGE}" # Double-quoted arguments ("foo").
        ZSH_HIGHLIGHT_STYLES[function]="fg=${LIGHT_VSC_YELLOW}" # Functions.
        ZSH_HIGHLIGHT_STYLES[globbing]="fg=${LIGHT_VSC_BLUE}" # Globbing expressions (*.txt).
        ZSH_HIGHLIGHT_STYLES[path_prefix]="fg=${LIGHT_VSC_BLUE},underline" # Prefixes of existing filenames.
        ZSH_HIGHLIGHT_STYLES[path]="fg=${LIGHT_VSC_BLUE}" # Existing filenames.
        ZSH_HIGHLIGHT_STYLES[precommand]="fg=${LIGHT_VSC_YELLOW}" # Precommand modifiers (e.g., noglob, builtin).
        ZSH_HIGHLIGHT_STYLES[process-substitution-delimiter]="fg=${LIGHT_VSC_PINK}" # Process substitution delimiters (<( and )).
        ZSH_HIGHLIGHT_STYLES[reserved-word]="fg=${LIGHT_VSC_PINK}" # Shell reserved words (if, for).
        ZSH_HIGHLIGHT_STYLES[single-hyphen-option]="fg=${LIGHT_VSC_BLUE}" # Single-hyphen options (-o).
        ZSH_HIGHLIGHT_STYLES[single-quoted-argument]="fg=${LIGHT_VSC_ORANGE}" # Single-quoted arguments ('foo').
        ZSH_HIGHLIGHT_STYLES[unknown-token]="fg=${LIGHT_VSC_RED}" # Everything else.

        # https://github.com/zsh-users/zsh-syntax-highlighting/blob/master/docs/highlighters/regexp.md
        ZSH_HIGHLIGHT_REGEXP=(
            '\$([[:alnum:]_]+|\{[[:alnum:]_]+\})' "fg=${LIGHT_VSC_BLUE}" # Unquoted dollar variables (e.g. `$foo`, `${foo}` not in double quotes)
        )

        ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE="fg=${LIGHT_VSC_SUGGESTION}"
    else
        # https://github.com/zsh-users/zsh-syntax-highlighting/blob/master/docs/highlighters/main.md
        ZSH_HIGHLIGHT_STYLES[alias]="fg=${DARK_VSC_YELLOW}" # Aliases.
        ZSH_HIGHLIGHT_STYLES[arg0]="fg=${DARK_VSC_LIGHT_GREEN}" # A command word other than one of those enumerated above (other than a command, precommand, alias, function, or shell builtin command)..
        ZSH_HIGHLIGHT_STYLES[assign]="fg=${DARK_VSC_LIGHT_BLUE}" # Assign - parameter assignments (x=foo and x=( )).
        ZSH_HIGHLIGHT_STYLES[back-dollar-quoted-argument]="fg=${DARK_VSC_YELLOW_ORANGE}" #  Backslash escape sequences inside dollar-quoted arguments (\x in $'\x48').
        ZSH_HIGHLIGHT_STYLES[back-double-quoted-argument]="fg=${DARK_VSC_YELLOW_ORANGE}" #  Backslash escape sequences inside double-quoted arguments (\" in "foo\"bar").
        ZSH_HIGHLIGHT_STYLES[back-quoted-argument-delimiter]="fg=${DARK_VSC_PINK}" # Backtick command substitution delimiters (`).
        ZSH_HIGHLIGHT_STYLES[builtin]="fg=${DARK_VSC_YELLOW}" # Shell builtin commands (shift, pwd, zstyle).
        ZSH_HIGHLIGHT_STYLES[command-substitution-delimiter]="fg=${DARK_VSC_PINK}" # Command substitution delimiters ($( and )).
        ZSH_HIGHLIGHT_STYLES[command]="fg=${DARK_VSC_YELLOW}" # Commands.
        ZSH_HIGHLIGHT_STYLES[comment]="fg=${DARK_VSC_GREEN}" # Comments.
        ZSH_HIGHLIGHT_STYLES[dollar-double-quoted-argument]="fg=${DARK_VSC_BLUE}" # Parameter expansion inside double quotes ($foo inside "").
        ZSH_HIGHLIGHT_STYLES[double-hyphen-option]="fg=${DARK_VSC_BLUE}" # Double-hyphen options (--option).
        ZSH_HIGHLIGHT_STYLES[double-quoted-argument]="fg=${DARK_VSC_ORANGE}" # Double-quoted arguments ("foo").
        ZSH_HIGHLIGHT_STYLES[function]="fg=${DARK_VSC_YELLOW}" # Functions.
        ZSH_HIGHLIGHT_STYLES[globbing]="fg=${DARK_VSC_BLUE}" # Globbing expressions (*.txt).
        ZSH_HIGHLIGHT_STYLES[path_prefix]="fg=${DARK_VSC_BLUE},underline" # Prefixes of existing filenames.
        ZSH_HIGHLIGHT_STYLES[path]="fg=${DARK_VSC_BLUE}" # Existing filenames.
        ZSH_HIGHLIGHT_STYLES[precommand]="fg=${DARK_VSC_YELLOW}" # Precommand modifiers (e.g., noglob, builtin).
        ZSH_HIGHLIGHT_STYLES[process-substitution-delimiter]="fg=${DARK_VSC_PINK}" # Process substitution delimiters (<( and )).
        ZSH_HIGHLIGHT_STYLES[reserved-word]="fg=${DARK_VSC_PINK}" # Shell reserved words (if, for).
        ZSH_HIGHLIGHT_STYLES[single-hyphen-option]="fg=${DARK_VSC_BLUE}" # Single-hyphen options (-o).
        ZSH_HIGHLIGHT_STYLES[single-quoted-argument]="fg=${DARK_VSC_ORANGE}" # Single-quoted arguments ('foo').
        ZSH_HIGHLIGHT_STYLES[unknown-token]="fg=${DARK_VSC_RED}" # Everything else.

        # https://github.com/zsh-users/zsh-syntax-highlighting/blob/master/docs/highlighters/regexp.md
        ZSH_HIGHLIGHT_REGEXP=(
            '\$([[:alnum:]_]+|\{[[:alnum:]_]+\})' "fg=${DARK_VSC_BLUE}" # Unquoted dollar variables (e.g. `$foo`, `${foo}` not in double quotes)
        )

        ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE="fg=${DARK_VSC_SUGGESTION}"
    fi
}

# for k in ${(k)ZSH_HIGHLIGHT_STYLES}; do print "$k -> $ZSH_HIGHLIGHT_STYLES[$k]"; done | sort

### starship ###################################################################

update_starship_color_theme() {
    if [[ "${TERMINAL_COLOR_THEME}" == "light" ]]; then
        starship config palette vscode-light
    else
        starship config palette vscode-dark
    fi
}

### logic ######################################################################

# on_theme_change() {
#     local fd=$1
#     local err=$2
#     local line

#     if [[ -n $err ]] || ! read -r -u $fd line; then
#         zle -F $fd
#         exec {fd} > &-
#         terminal_color_theme_fd=0
#         return
#     fi

#     if [[ $line == *"uint32 2"* ]]; then
#         TERMINAL_COLOR_THEME="light"
#     else
#         TERMINAL_COLOR_THEME="dark"
#     fi

#     # If a program can handle toggling between light/dark theme itself, let it
#     # handle it themself. Otherwise, add a function here.
#     update_completion_color_theme
#     update_syntax_highlighting_color_theme
#     update_starship_color_theme

#     zle reset-prompt
# }

# start_theme_watch() {
#     if (( terminal_color_theme_fd != 0 )); then
#         return
#     fi

#     exec {terminal_color_theme_fd} < <(gdbus monitor --session \
#         --dest org.freedesktop.portal.Desktop \
#         --object-path /org/freedesktop/portal/desktop \
#         | grep --line-buffered "org.freedesktop.appearance.*color-scheme")

#     zle -F $terminal_color_theme_fd on_theme_change
# }

# if ! command -v gdbus &> /dev/null; then
#     echo "gdbus not found. Light/dark theme toggling disabled. Defaulting to dark."
#     TERMINAL_COLOR_THEME="dark"
# else
#     TERMINAL_COLOR_THEME="dark"

#     # Ask gdbus for the current setting, rather than waiting for the first switch.
#     if gdbus call \
#             --session \
#             --dest org.freedesktop.portal.Desktop \
#             --object-path /org/freedesktop/portal/desktop \
#             --method org.freedesktop.portal.Settings.ReadOne org.freedesktop.appearance color-scheme \
#             2>/dev/null \
#             | grep --quiet "uint32 2"; then
#         TERMINAL_COLOR_THEME="light"
#     fi

#     # Only reset this if it does not already hold a pipe number, so that re-sourcing
#     # this file does not start a second monitor. Why -z and not != 0. On the very
#     # first source the variable doesn't exist yet, and -z treats "unset" and "empty"
#     # alike.
#     if [[ -z $terminal_color_theme_fd ]]; then
#         terminal_color_theme_fd=0
#     fi

#     autoload -Uz add-zsh-hook
#     add-zsh-hook precmd start_theme_watch
# fi

apply_color_theme() {
    # If a program can handle toggling between light/dark theme itself, let it
    # handle it themself. Otherwise, add a function here.

    update_completion_color_theme
    update_syntax_highlighting_color_theme
    update_starship_color_theme
}

on_theme_change() {
    local fd=$1 
    local reason=${2-} 
    local line
    local new_theme

    # EOF or error: tear the watch down so the precmd hook can start a fresh one.
    # Without this the fd stays registered forever, and on some zsh versions an
    # fd sitting at EOF is permanently "readable", so this handler spins.
    if [[ -n $reason ]] || ! read -r -u $fd line; then
        zle -F $fd
        exec {terminal_color_theme_fd}>&-
        terminal_color_theme_fd=
        terminal_color_theme_pid=
        return
    fi

    # The portal also emits org.gnome.desktop.interface color-scheme as a string
    # ('prefer-light'), which contains no "uint32 2" and would wrongly fall
    # through to dark. Only the appearance namespace is authoritative here.
    if [[ $line != *"org.freedesktop.appearance"*"color-scheme"* ]]; then
        return
    fi

    if [[ $line == *"uint32 2"* ]]; then
        new_theme="light"
    else
        new_theme="dark"
    fi

    if [[ $new_theme == "${TERMINAL_COLOR_THEME}" ]]; then
        return
    fi

    TERMINAL_COLOR_THEME=$new_theme

    apply_color_theme

    zle reset-prompt
}

start_theme_watch() {
    if [[ -n $terminal_color_theme_fd ]]; then
        return
    fi

    # stdbuf: gdbus prints via glib's g_print, which is fully buffered when
    # stdout is a pipe. exec: so $! is gdbus itself and stop_theme_watch can
    # kill exactly the right process.
    exec {terminal_color_theme_fd}< <(exec stdbuf -oL gdbus monitor --session \
        --dest org.freedesktop.portal.Desktop \
        --object-path /org/freedesktop/portal/desktop)

    terminal_color_theme_pid=$!

    zle -F $terminal_color_theme_fd on_theme_change
}

stop_theme_watch() {
    # Otherwise every closed terminal leaves a gdbus behind.
    if [[ -n $terminal_color_theme_pid ]]; then
        kill $terminal_color_theme_pid 2>/dev/null
    fi

    if [[ -n $terminal_color_theme_fd ]]; then
        exec {terminal_color_theme_fd}>&-
    fi
}

if ! command -v gdbus &> /dev/null || ! command -v stdbuf &> /dev/null; then
    if [[ -o interactive ]]; then
        print -u2 "gdbus/stdbuf not found. Light/dark theme toggling disabled. Defaulting to dark."
    fi

    typeset -g TERMINAL_COLOR_THEME="dark"

    apply_color_theme
else
    # Empty means "watch not running". The ${var-} form preserves any existing
    # value, so re-sourcing this file does not start a second monitor.
    typeset -g TERMINAL_COLOR_THEME="${TERMINAL_COLOR_THEME:-dark}"
    typeset -g terminal_color_theme_fd="${terminal_color_theme_fd-}"
    typeset -g terminal_color_theme_pid="${terminal_color_theme_pid-}"

    # Ask gdbus for the current setting, rather than waiting for the first
    # switch. Skipped when a watch is already live, since the cached value is
    # then known-good. --timeout stops a wedged portal hanging shell startup.
    if [[ -z $terminal_color_theme_fd ]]; then
        if gdbus call \
                --session \
                --timeout 2 \
                --dest org.freedesktop.portal.Desktop \
                --object-path /org/freedesktop/portal/desktop \
                --method org.freedesktop.portal.Settings.ReadOne org.freedesktop.appearance color-scheme \
                2>/dev/null \
                | grep --quiet "uint32 2"; then
            TERMINAL_COLOR_THEME="light"
        else
            TERMINAL_COLOR_THEME="dark"
        fi
    fi

    apply_color_theme

    autoload -Uz add-zsh-hook
    add-zsh-hook precmd start_theme_watch
    add-zsh-hook zshexit stop_theme_watch
fi