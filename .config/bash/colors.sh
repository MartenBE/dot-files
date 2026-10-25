#!/usr/bin/env bash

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
LIGHT_VSC_ACCENT_BLUE="#267f99"
LIGHT_VSC_DARK_BLUE="#007acc"
LIGHT_VSC_MEDIUM_BLUE="#18a2fe"
LIGHT_VSC_DISABLED_BLUE="#729db3"
LIGHT_VSC_LIGHT_BLUE="#001080"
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

__flyline_apply_light() {
    flyline set-style --default-theme light \
        bash-reserved="${LIGHT_VSC_PINK}" \
        comment="${LIGHT_VSC_GREEN}" \
        double-quoted-text="${LIGHT_VSC_LIGHT_RED}" \
        env-var="${LIGHT_VSC_LIGHT_BLUE}" \
        inline-suggestion="${LIGHT_VSC_SUGGESTION}" \
        opening-and-closing-pair="${LIGHT_VSC_PINK}" \
        rainbow-bracket1="${LIGHT_VSC_LIGHT_RED}" \
        rainbow-bracket2="${LIGHT_VSC_LIGHT_RED}" \
        rainbow-bracket3="${LIGHT_VSC_LIGHT_RED}" \
        rainbow-bracket4="${LIGHT_VSC_LIGHT_RED}" \
        recognised-command="${LIGHT_VSC_YELLOW}" \
        single-quoted-text="${LIGHT_VSC_LIGHT_RED}" \
        unrecognised-env-var="${LIGHT_VSC_RED}" \
        unrecognised-command="${LIGHT_VSC_RED}"
}

__flyline_apply_dark() {
    flyline set-style --default-theme dark \
        bash-reserved="${DARK_VSC_PINK}" \
        comment="${DARK_VSC_GREEN}" \
        double-quoted-text="${DARK_VSC_ORANGE}" \
        env-var="${DARK_VSC_LIGHT_BLUE}" \
        inline-suggestion="${DARK_VSC_SUGGESTION}" \
        opening-and-closing-pair="${DARK_VSC_PINK}" \
        rainbow-bracket1="${DARK_VSC_ORANGE}" \
        rainbow-bracket2="${DARK_VSC_ORANGE}" \
        rainbow-bracket3="${DARK_VSC_ORANGE}" \
        rainbow-bracket4="${DARK_VSC_ORANGE}" \
        recognised-command="${DARK_VSC_YELLOW}" \
        single-quoted-text="${DARK_VSC_ORANGE}" \
        unrecognised-env-var="${DARK_VSC_RED}" \
        unrecognised-command="${DARK_VSC_RED}"
}

# Prints `light` or `dark` based on the desktop's color scheme preference.
# 0 = no preference, 1 = prefer dark, 2 = prefer light.
__terminal_color_theme() {
    if gdbus call \
            --session \
            --timeout 2 \
            --dest org.freedesktop.portal.Desktop \
            --object-path /org/freedesktop/portal/desktop \
            --method org.freedesktop.portal.Settings.ReadOne org.freedesktop.appearance color-scheme \
            2>/dev/null \
            | grep --quiet "uint32 2"; then
        echo "light"
    else
        echo "dark"
    fi
}

# Re-applies the flyline style only when the desktop theme changed. Preserves
# `$?` so starship still sees the exit status of the last command.
__flyline_sync_theme() {
    local status=$? theme
    theme=$(__terminal_color_theme)
    if [ "${theme}" != "${TERMINAL_COLOR_THEME}" ]; then
        if [ "${theme}" == "light" ]; then
            TERMINAL_COLOR_THEME="light"
            __flyline_apply_light
            starship config palette vscode-light
            export DELTA_FEATURES="vscode-light"
        else
            TERMINAL_COLOR_THEME="dark"
            __flyline_apply_dark
            starship config palette vscode-dark
            export DELTA_FEATURES="vscode-dark"
        fi
    fi
    return "${status}"
}

__flyline_sync_theme

# Add `__flyline_sync_theme` to prompt hookif it is not already there.
# if [[ "${PROMPT_COMMAND[*]}" != *__flyline_sync_theme* ]]; then
#     PROMPT_COMMAND+=(__flyline_sync_theme)
# fi
#
# Run via starship's user hook rather than `PROMPT_COMMAND`: starship calls it
# inside `starship_precmd` *before* rendering `PS1`, so the new palette is used
# on the very next prompt. Appending to `PROMPT_COMMAND` runs it after `PS1` was
# already built, which needed a second Enter before the theme switched.
starship_precmd_user_func=__flyline_sync_theme
