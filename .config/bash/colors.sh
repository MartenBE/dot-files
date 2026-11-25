#!/usr/bin/env bash

# VS Code's "Dark Modern" / "Light Modern" themes (syntax colors from "Dark+" / "Light+"), from
# github.com/microsoft/vscode @ d0ba83679483 (main, 2026-11-25). The comments name the VS Code color
# key or TextMate scope, look them up again with ~/.claude/skills/vscode-modern/scripts/vscode_colors.py .

### dark #######################################################################

# Interface (workbench color keys).
DARK_VSC_FOREGROUND="#cccccc" # editor.foreground
DARK_VSC_BACKGROUND="#1f1f1f" # editor.background
DARK_VSC_ACCENT="#0078d4" # focusBorder, statusBarItem.remoteBackground
DARK_VSC_DESCRIPTION="#9d9d9d" # descriptionForeground
DARK_VSC_SELECTION="#264f78" # editor.selectionBackground
DARK_VSC_GHOST_TEXT="#6b6b6b" # editorGhostText.foreground, blended onto editor.background
DARK_VSC_BRACKET_MATCH="#1c261c" # editorBracketMatch.background, blended onto editor.background
DARK_VSC_LIST_HIGHLIGHT="#2aaaff" # list.highlightForeground
DARK_VSC_LIST_FOCUS_BACKGROUND="#04395e" # quickInputList.focusBackground
DARK_VSC_LIST_FOCUS_FOREGROUND="#ffffff" # quickInputList.focusForeground
DARK_VSC_LIST_FOCUS_HIGHLIGHT="#2aaaff" # quickInputList.focusHighlightForeground
DARK_VSC_INPUT_PLACEHOLDER="#989898" # input.placeholderForeground
DARK_VSC_PICKER_GROUP="#3794ff" # pickerGroup.foreground
DARK_VSC_PICKER_GROUP_BORDER="#3c3c3c" # pickerGroup.border
DARK_VSC_WIDGET_BORDER="#313131" # widget.border
DARK_VSC_SCROLLBAR="#434343" # scrollbarSlider.background, blended onto editor.background
DARK_VSC_LINE_NUMBER="#6e7681" # editorLineNumber.foreground
DARK_VSC_GIT_ADDED="#81b88b" # gitDecoration.addedResourceForeground
DARK_VSC_GIT_UNTRACKED="#73c991" # gitDecoration.untrackedResourceForeground
DARK_VSC_GIT_MODIFIED="#e2c08d" # gitDecoration.modifiedResourceForeground
DARK_VSC_GIT_DELETED="#c74e39" # gitDecoration.deletedResourceForeground
DARK_VSC_GIT_RENAMED="#73c991" # gitDecoration.renamedResourceForeground
DARK_VSC_GIT_IGNORED="#8c8c8c" # gitDecoration.ignoredResourceForeground
DARK_VSC_GIT_CONFLICTING="#e4676b" # gitDecoration.conflictingResourceForeground

# Syntax (TextMate scopes).
DARK_VSC_COMMENT="#6a9955" # comment
DARK_VSC_STRING="#ce9178" # string
DARK_VSC_KEYWORD_CONTROL="#c586c0" # keyword.control
DARK_VSC_FUNCTION="#dcdcaa" # entity.name.function
DARK_VSC_VARIABLE="#9cdcfe" # variable
DARK_VSC_INVALID="#f44747" # invalid
DARK_VSC_HEADING="#569cd6" # markup.heading
DARK_VSC_INLINE_CODE="#ce9178" # markup.inline.raw

# bat draws its grid and line numbers in the `gutterForeground` of its theme, which the themes in
# ~/.config/bat/themes set to editorLineNumber.foreground (`*_VSC_LINE_NUMBER`). Before that, bat used its
# built-in grid color #444444 (https://github.com/sharkdp/bat/commit/25083232640dfe06334c929cb16333a9bd873195).
# Mentioned here for reference, so it is easily found when I want to customize
# the colors of other tools as well to match.

### light ######################################################################

# Interface (workbench color keys).
LIGHT_VSC_FOREGROUND="#3b3b3b" # editor.foreground
LIGHT_VSC_BACKGROUND="#ffffff" # editor.background
LIGHT_VSC_ACCENT="#005fb8" # focusBorder, statusBarItem.remoteBackground
LIGHT_VSC_DESCRIPTION="#3b3b3b" # descriptionForeground
LIGHT_VSC_SELECTION="#add6ff" # editor.selectionBackground
LIGHT_VSC_GHOST_TEXT="#888888" # editorGhostText.foreground, blended onto editor.background
LIGHT_VSC_BRACKET_MATCH="#e5efe5" # editorBracketMatch.background, blended onto editor.background
LIGHT_VSC_LIST_HIGHLIGHT="#0066bf" # list.highlightForeground
LIGHT_VSC_LIST_FOCUS_BACKGROUND="#005fb8" # quickInputList.focusBackground
LIGHT_VSC_LIST_FOCUS_FOREGROUND="#ffffff" # quickInputList.focusForeground
LIGHT_VSC_LIST_FOCUS_HIGHLIGHT="#ffffff" # quickInputList.focusHighlightForeground
LIGHT_VSC_INPUT_PLACEHOLDER="#767676" # input.placeholderForeground
LIGHT_VSC_PICKER_GROUP="#8b949e" # pickerGroup.foreground
LIGHT_VSC_PICKER_GROUP_BORDER="#e5e5e5" # pickerGroup.border
LIGHT_VSC_WIDGET_BORDER="#e5e5e5" # widget.border
LIGHT_VSC_SCROLLBAR="#c1c1c1" # scrollbarSlider.background, blended onto editor.background
LIGHT_VSC_LINE_NUMBER="#6e7681" # editorLineNumber.foreground
LIGHT_VSC_GIT_ADDED="#587c0c" # gitDecoration.addedResourceForeground
LIGHT_VSC_GIT_UNTRACKED="#007100" # gitDecoration.untrackedResourceForeground
LIGHT_VSC_GIT_MODIFIED="#895503" # gitDecoration.modifiedResourceForeground
LIGHT_VSC_GIT_DELETED="#ad0707" # gitDecoration.deletedResourceForeground
LIGHT_VSC_GIT_RENAMED="#007100" # gitDecoration.renamedResourceForeground
LIGHT_VSC_GIT_IGNORED="#8e8e90" # gitDecoration.ignoredResourceForeground
LIGHT_VSC_GIT_CONFLICTING="#ad0707" # gitDecoration.conflictingResourceForeground

# Syntax (TextMate scopes).
LIGHT_VSC_COMMENT="#008000" # comment
LIGHT_VSC_STRING="#a31515" # string
LIGHT_VSC_KEYWORD_CONTROL="#af00db" # keyword.control
LIGHT_VSC_FUNCTION="#795e26" # entity.name.function
LIGHT_VSC_VARIABLE="#001080" # variable
LIGHT_VSC_INVALID="#cd3131" # invalid
LIGHT_VSC_HEADING="#800000" # markup.heading
LIGHT_VSC_INLINE_CODE="#800000" # markup.inline.raw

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

### eza ########################################################################

# Prints the colors of the git status column of `eza --git` (see eza.sh), like the file names in VS Code's
# explorer (gitDecoration.*), for the palette with prefix $1 (DARK or LIGHT). eza has one color for "new",
# which mostly marks untracked files.
__eza_git_colors() {
    local theme="${1}" pair name hex colors=""
    for pair in ga:GIT_UNTRACKED gm:GIT_MODIFIED gd:GIT_DELETED gv:GIT_RENAMED gt:GIT_MODIFIED gi:GIT_IGNORED gc:GIT_CONFLICTING; do
        name="${theme}_VSC_${pair#*:}"
        hex="${!name#\#}"
        colors+="${pair%%:*}=38;2;$((16#${hex:0:2}));$((16#${hex:2:2}));$((16#${hex:4:2})):"
    done
    echo "${colors}"
}

### fzf ########################################################################

# Prints the --color option of fzf for the palette with prefix $1 (DARK or LIGHT), like VS Code's quick
# open (quickInput*, quickInputList.*). The background stays the terminal's (editor.background).
__fzf_colors() {
    local theme="${1}" pair name colors="--color=${1,,}"
    for pair in fg:FOREGROUND query:FOREGROUND ghost:INPUT_PLACEHOLDER info:DESCRIPTION header:PICKER_GROUP \
        hl:LIST_HIGHLIGHT bg+:LIST_FOCUS_BACKGROUND fg+:LIST_FOCUS_FOREGROUND hl+:LIST_FOCUS_HIGHLIGHT \
        pointer:LIST_FOCUS_FOREGROUND prompt:ACCENT marker:ACCENT spinner:ACCENT \
        border:WIDGET_BORDER separator:PICKER_GROUP_BORDER scrollbar:SCROLLBAR; do
        name="${theme}_VSC_${pair#*:}"
        colors+=",${pair%%:*}:${!name}"
    done
    echo "${colors},gutter:-1"
}

### claude code ################################################################

# Sets the theme of new Claude Code sessions to ~/.claude/themes/vscode-$1.json ($1 is light or dark).
# Claude Code reads its theme when a session starts: a running session keeps its theme until /theme.
# A theme picked with /theme other than these and the plain auto/dark/light is left alone.
__claude_code_apply_theme() {
    local settings="${HOME}/.claude/settings.json" theme="custom:vscode-${1}" current
    if [ ! -f "${settings}" ] || ! command -v jq &> /dev/null; then
        return 0
    fi
    current=$(jq --raw-output '.theme // "dark"' "${settings}" 2>/dev/null) || return 0
    case "${current}" in
        "${theme}") return 0 ;;
        auto | dark | light | custom:vscode-dark | custom:vscode-light) ;;
        *) return 0 ;;
    esac
    jq --arg theme "${theme}" '.theme = $theme' "${settings}" > "${settings}.tmp" \
        && mv "${settings}.tmp" "${settings}"
}

### completion #################################################################

# Notes on the less obvious styles:
# - flyline colors brackets and quotes alike (rainbow-bracket*). In VS Code the quotes are part of the
#   string, so all levels use the string color.
# - matching-char marks the characters matched by fuzzy search: bold list.highlightForeground, as in VS Code.
# - opening-and-closing-pair is the bracket or quote matching the one at the cursor. VS Code draws a box
#   (editorBracketMatch.border) around a faint background, the underline stands in for the box.
# - VS Code doesn't flag unknown commands or variables, `invalid` is the closest scope.
__flyline_apply_light() {
    flyline set-style --default-theme light \
        bash-reserved="${LIGHT_VSC_KEYWORD_CONTROL}" \
        comment="${LIGHT_VSC_COMMENT}" \
        double-quoted-text="${LIGHT_VSC_STRING}" \
        env-var="${LIGHT_VSC_VARIABLE}" \
        inline-suggestion="${LIGHT_VSC_GHOST_TEXT}" \
        markdown-code="${LIGHT_VSC_INLINE_CODE}" \
        markdown-heading1="bold ${LIGHT_VSC_HEADING}" \
        markdown-heading2="bold ${LIGHT_VSC_HEADING}" \
        markdown-heading3="bold ${LIGHT_VSC_HEADING}" \
        matching-char="bold ${LIGHT_VSC_LIST_HIGHLIGHT}" \
        opening-and-closing-pair="underline on ${LIGHT_VSC_BRACKET_MATCH}" \
        rainbow-bracket1="${LIGHT_VSC_STRING}" \
        rainbow-bracket2="${LIGHT_VSC_STRING}" \
        rainbow-bracket3="${LIGHT_VSC_STRING}" \
        rainbow-bracket4="${LIGHT_VSC_STRING}" \
        recognised-command="${LIGHT_VSC_FUNCTION}" \
        selected-text="on ${LIGHT_VSC_SELECTION}" \
        single-quoted-text="${LIGHT_VSC_STRING}" \
        unrecognised-env-var="${LIGHT_VSC_INVALID}" \
        unrecognised-command="${LIGHT_VSC_INVALID}"
}

__flyline_apply_dark() {
    flyline set-style --default-theme dark \
        bash-reserved="${DARK_VSC_KEYWORD_CONTROL}" \
        comment="${DARK_VSC_COMMENT}" \
        double-quoted-text="${DARK_VSC_STRING}" \
        env-var="${DARK_VSC_VARIABLE}" \
        inline-suggestion="${DARK_VSC_GHOST_TEXT}" \
        markdown-code="${DARK_VSC_INLINE_CODE}" \
        markdown-heading1="bold ${DARK_VSC_HEADING}" \
        markdown-heading2="bold ${DARK_VSC_HEADING}" \
        markdown-heading3="bold ${DARK_VSC_HEADING}" \
        matching-char="bold ${DARK_VSC_LIST_HIGHLIGHT}" \
        opening-and-closing-pair="underline on ${DARK_VSC_BRACKET_MATCH}" \
        rainbow-bracket1="${DARK_VSC_STRING}" \
        rainbow-bracket2="${DARK_VSC_STRING}" \
        rainbow-bracket3="${DARK_VSC_STRING}" \
        rainbow-bracket4="${DARK_VSC_STRING}" \
        recognised-command="${DARK_VSC_FUNCTION}" \
        selected-text="on ${DARK_VSC_SELECTION}" \
        single-quoted-text="${DARK_VSC_STRING}" \
        unrecognised-env-var="${DARK_VSC_INVALID}" \
        unrecognised-command="${DARK_VSC_INVALID}"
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

# Re-applies the flyline style, and the colors of the other tools that can't follow the terminal's theme
# by themselves, only when the desktop theme changed. Preserves `$?` so starship still sees the exit status
# of the last command.
__flyline_sync_theme() {
    local status=$? theme
    theme=$(__terminal_color_theme)
    if [ "${theme}" != "${TERMINAL_COLOR_THEME}" ]; then
        if [ "${theme}" == "light" ]; then
            TERMINAL_COLOR_THEME="light"
            __flyline_apply_light
            starship config palette vscode-light
            export ATUIN_THEME__NAME="vscode-light" # See ~/.config/atuin/themes.
            export DELTA_FEATURES="vscode-light"
            EZA_COLORS="${EZA_COLORS_WITHOUT_GIT}$(__eza_git_colors LIGHT)"
            FZF_DEFAULT_OPTS="${FZF_DEFAULT_OPTS_WITHOUT_COLORS} $(__fzf_colors LIGHT)"
            export EZA_COLORS FZF_DEFAULT_OPTS
            __export_pagers "-light" # See env.sh.
            __claude_code_apply_theme light
        else
            TERMINAL_COLOR_THEME="dark"
            __flyline_apply_dark
            starship config palette vscode-dark
            export ATUIN_THEME__NAME="vscode-dark" # See ~/.config/atuin/themes.
            export DELTA_FEATURES="vscode-dark"
            EZA_COLORS="${EZA_COLORS_WITHOUT_GIT}$(__eza_git_colors DARK)"
            FZF_DEFAULT_OPTS="${FZF_DEFAULT_OPTS_WITHOUT_COLORS} $(__fzf_colors DARK)"
            export EZA_COLORS FZF_DEFAULT_OPTS
            __export_pagers "" # See env.sh.
            __claude_code_apply_theme dark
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
