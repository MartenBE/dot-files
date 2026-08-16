#!/usr/bin/env zsh

ZSH_HIGHLIGHT_HIGHLIGHTERS=(main regexp)

typeset -gA ZSH_HIGHLIGHT_STYLES
typeset -gA ZSH_HIGHLIGHT_REGEXP

__apply_syntax_colors() {
    if [[ "${TERMINAL_COLOR_THEME}" == "light" ]]; then
        # https://github.com/zsh-users/zsh-syntax-highlighting/blob/master/docs/highlighters/main.md
        ZSH_HIGHLIGHT_STYLES[arg0]="fg=${LIGHT_CONSTANT_NUMERIC}"
        ZSH_HIGHLIGHT_STYLES[back-dollar-quoted-argument]="fg=${LIGHT_ESCAPED_CHAR}"
        ZSH_HIGHLIGHT_STYLES[back-double-quoted-argument]="fg=${LIGHT_ESCAPED_CHAR}"
        ZSH_HIGHLIGHT_STYLES[command-substitution-delimiter]="fg=${LIGHT_CONTROL_FLOW}"
        ZSH_HIGHLIGHT_STYLES[comment]="fg=${LIGHT_COMMENT}"
        ZSH_HIGHLIGHT_STYLES[dollar-double-quoted-argument]="fg=${LIGHT_KEYWORD_OR_VARIABLE}"
        ZSH_HIGHLIGHT_STYLES[double-quoted-argument]="fg=${LIGHT_STRING}"
        ZSH_HIGHLIGHT_STYLES[globbing]="fg=${LIGHT_KEYWORD_OR_VARIABLE}"
        ZSH_HIGHLIGHT_STYLES[path]="fg=${LIGHT_KEYWORD_OR_VARIABLE}"
        ZSH_HIGHLIGHT_STYLES[path_prefix]="fg=${LIGHT_KEYWORD_OR_VARIABLE}"
        ZSH_HIGHLIGHT_STYLES[process-substitution-delimiter]="fg=${LIGHT_CONTROL_FLOW}"
        ZSH_HIGHLIGHT_STYLES[reserved-word]="fg=${LIGHT_CONTROL_FLOW}"
        ZSH_HIGHLIGHT_STYLES[single-quoted-argument]="fg=${LIGHT_STRING}"
        ZSH_HIGHLIGHT_STYLES[unknown-token]="fg=${LIGHT_ERROR}"

        # https://github.com/zsh-users/zsh-syntax-highlighting/blob/master/docs/highlighters/regexp.md
        ZSH_HIGHLIGHT_REGEXP=(
            '\$([[:alnum:]_]+|\{[[:alnum:]_]+\})' "fg=${LIGHT_KEYWORD_OR_VARIABLE}" # Unquoted dollar variables (e.g. `$foo`, `${foo}` not in double quotes)
        )
    else
        # https://github.com/zsh-users/zsh-syntax-highlighting/blob/master/docs/highlighters/main.md
        ZSH_HIGHLIGHT_STYLES[arg0]="fg=${DARK_CONSTANT_NUMERIC}"
        ZSH_HIGHLIGHT_STYLES[back-dollar-quoted-argument]="fg=${DARK_ESCAPED_CHAR}"
        ZSH_HIGHLIGHT_STYLES[back-double-quoted-argument]="fg=${DARK_ESCAPED_CHAR}"
        ZSH_HIGHLIGHT_STYLES[command-substitution-delimiter]="fg=${DARK_CONTROL_FLOW}"
        ZSH_HIGHLIGHT_STYLES[comment]="fg=${DARK_COMMENT}"
        ZSH_HIGHLIGHT_STYLES[dollar-double-quoted-argument]="fg=${DARK_KEYWORD_OR_VARIABLE}"
        ZSH_HIGHLIGHT_STYLES[double-quoted-argument]="fg=${DARK_STRING}"
        ZSH_HIGHLIGHT_STYLES[globbing]="fg=${DARK_KEYWORD_OR_VARIABLE}"
        ZSH_HIGHLIGHT_STYLES[path]="fg=${DARK_KEYWORD_OR_VARIABLE}"
        ZSH_HIGHLIGHT_STYLES[path_prefix]="fg=${DARK_KEYWORD_OR_VARIABLE},underline"
        ZSH_HIGHLIGHT_STYLES[process-substitution-delimiter]="fg=${DARK_CONTROL_FLOW}"
        ZSH_HIGHLIGHT_STYLES[reserved-word]="fg=${DARK_CONTROL_FLOW}"
        ZSH_HIGHLIGHT_STYLES[single-quoted-argument]="fg=${DARK_STRING}"
        ZSH_HIGHLIGHT_STYLES[unknown-token]="fg=${DARK_ERROR}"

        # https://github.com/zsh-users/zsh-syntax-highlighting/blob/master/docs/highlighters/regexp.md
        ZSH_HIGHLIGHT_REGEXP=(
            '\$([[:alnum:]_]+|\{[[:alnum:]_]+\})' "fg=${DARK_KEYWORD_OR_VARIABLE}" # Unquoted dollar variables (e.g. `$foo`, `${foo}` not in double quotes)
        )
    fi
}

# TODO: Activate this also when OSC detects theme change.
__apply_syntax_colors
