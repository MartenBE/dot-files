#!/usr/bin/env zsh

#  0 black
#  1 red
#  2 green
#  3 yellow (orange)
#  4 blue
#  5 magenta
#  6 cyan
#  7 white (lightgrey)
#  --- The colors below are only addressable using their number
#  8 bright black (gray)
#  9 bright red
# 10 bright green
# 11 bright yellow
# 12 bright blue
# 13 bright magenta
# 14 bright cyan
# 15 bright white

### ls colors ##################################################################

# dircolors --print-ls-colors

DIRCOLORS_FILE="${HOME}/.dircolors"

if [ -r "${DIRCOLORS_FILE}" ] && command -v dircolors &> /dev/null
then
    eval "$(dircolors -b "${DIRCOLORS_FILE}")"
else
    eval "$(dircolors -b)"   # fall back to the built-in database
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

zstyle ':completion:*' format '%F{8}--- %d ---%f'
zstyle ':completion:*:*:*:*:corrections' format '%F{1}--- %d  (errors: %e) ---%f'
zstyle ':completion:*:*:*:*:warnings' format '%F{1}󰦀 No matches found.%f'

### highlighting ###############################################################

ZSH_HIGHLIGHT_HIGHLIGHTERS=(main regexp)

# https://github.com/zsh-users/zsh-syntax-highlighting/blob/master/docs/highlighters/main.md
typeset -gA ZSH_HIGHLIGHT_STYLES
ZSH_HIGHLIGHT_STYLES[alias]="fg=11" # Aliases.
ZSH_HIGHLIGHT_STYLES[arg0]="fg=11" # A command word other than one of those enumerated above (other than a command, precommand, alias, function, or shell builtin command)..
ZSH_HIGHLIGHT_STYLES[assign]="fg=12" # Assign - parameter assignments (x=foo and x=( )).
ZSH_HIGHLIGHT_STYLES[back-double-quoted-argument]="fg=3" #  Backslash escape sequences inside double-quoted arguments (\" in "foo\"bar").
ZSH_HIGHLIGHT_STYLES[back-quoted-argument-delimiter]="fg=13" # Backtick command substitution delimiters (`).
ZSH_HIGHLIGHT_STYLES[builtin]="fg=11" # Shell builtin commands (shift, pwd, zstyle).
ZSH_HIGHLIGHT_STYLES[command-substitution-delimiter]="fg=13" # Command substitution delimiters ($( and )).
ZSH_HIGHLIGHT_STYLES[command]="fg=11" # Commands.
ZSH_HIGHLIGHT_STYLES[comment]="fg=2" # Comments.
ZSH_HIGHLIGHT_STYLES[dollar-double-quoted-argument]="fg=12" # Parameter expansion inside double quotes ($foo inside "").
ZSH_HIGHLIGHT_STYLES[double-hyphen-option]="fg=4" # Double-hyphen options (--option).
ZSH_HIGHLIGHT_STYLES[double-quoted-argument]="fg=174" # Double-quoted arguments ("foo").
ZSH_HIGHLIGHT_STYLES[function]="fg=11" # Functions.
ZSH_HIGHLIGHT_STYLES[globbing]="fg=4" # Globbing expressions (*.txt).
ZSH_HIGHLIGHT_STYLES[path_prefix]="fg=4,underline" # Prefixes of existing filenames.
ZSH_HIGHLIGHT_STYLES[path]="fg=4" # Existing filenames.
ZSH_HIGHLIGHT_STYLES[precommand]="fg=11" # Precommand modifiers (e.g., noglob, builtin).
ZSH_HIGHLIGHT_STYLES[process-substitution-delimiter]="fg=13" # Process substitution delimiters (<( and )).
ZSH_HIGHLIGHT_STYLES[reserved-word]="fg=13" # Shell reserved words (if, for).
ZSH_HIGHLIGHT_STYLES[single-hyphen-option]="fg=4" # Single-hyphen options (-o).
ZSH_HIGHLIGHT_STYLES[single-quoted-argument]="fg=174" # Single-quoted arguments ('foo').
ZSH_HIGHLIGHT_STYLES[unknown-token]="fg=1" # Everything else.

# https://github.com/zsh-users/zsh-syntax-highlighting/blob/master/docs/highlighters/regexp.md
typeset -gA ZSH_HIGHLIGHT_REGEXP
# Unquoted dollar variables (e.g. `$foo`, `${foo}` not in double quotes).
ZSH_HIGHLIGHT_REGEXP+=('\$([[:alnum:]_]+|\{[[:alnum:]_]+\})' "fg=12")

ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE="fg=8"

# for k in ${(k)ZSH_HIGHLIGHT_STYLES}; do print "$k -> $ZSH_HIGHLIGHT_STYLES[$k]"; done | sort