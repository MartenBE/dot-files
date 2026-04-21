#!/usr/bin/env zsh

ZSH_HIGHLIGHT_HIGHLIGHTERS=(main regexp)

# https://github.com/zsh-users/zsh-syntax-highlighting/blob/master/docs/highlighters/main.md
typeset -A ZSH_HIGHLIGHT_STYLES
ZSH_HIGHLIGHT_STYLES[arg0]="fg=${CONSTANT_NUMERIC}"
ZSH_HIGHLIGHT_STYLES[back-dollar-quoted-argument]="fg=${ESCAPED_CHAR}"
ZSH_HIGHLIGHT_STYLES[back-double-quoted-argument]="fg=${ESCAPED_CHAR}"
ZSH_HIGHLIGHT_STYLES[command-substitution-delimiter]="fg=${CONTROL_FLOW}"
ZSH_HIGHLIGHT_STYLES[comment]="fg=${COMMENT}"
ZSH_HIGHLIGHT_STYLES[dollar-double-quoted-argument]="fg=${KEYWORD_OR_VARIABLE}"
ZSH_HIGHLIGHT_STYLES[double-quoted-argument]="fg=${STRING}"
ZSH_HIGHLIGHT_STYLES[globbing]="fg=${KEYWORD_OR_VARIABLE}"
ZSH_HIGHLIGHT_STYLES[path]="fg=${KEYWORD_OR_VARIABLE}"
ZSH_HIGHLIGHT_STYLES[path_prefix]="fg=${KEYWORD_OR_VARIABLE}"
ZSH_HIGHLIGHT_STYLES[process-substitution-delimiter]="fg=${CONTROL_FLOW}"
ZSH_HIGHLIGHT_STYLES[reserved-word]="fg=${CONTROL_FLOW}"
ZSH_HIGHLIGHT_STYLES[single-quoted-argument]="fg=${STRING}"
ZSH_HIGHLIGHT_STYLES[unknown-token]="fg=${ERROR}"

# https://github.com/zsh-users/zsh-syntax-highlighting/blob/master/docs/highlighters/regexp.md

typeset -A ZSH_HIGHLIGHT_REGEXP
ZSH_HIGHLIGHT_REGEXP+=('\$([[:alnum:]_]+|\{[[:alnum:]_]+\})' "fg=${KEYWORD_OR_VARIABLE}") # Unquoted dollar variables (e.g. `$foo`, `${foo}` not in double quotes)
