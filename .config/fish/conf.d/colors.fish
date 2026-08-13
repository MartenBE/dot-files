#!/usr/bin/env fish

# Based on https://github.com/Mofiqul/vscode.nvim/blob/main/lua/vscode/colors.lua.

function strip_hash --description 'Strip a leading # from hex color values for fish color values'
    if set -q argv[1]
        string replace -r '^#' '' -- $argv
    else
        string replace -r '^#' '' # reads stdin
    end
    return 0
end

function apply_syntax_colors --on-variable fish_terminal_color_theme --description 'Sync fish syntax-highlighting colors with the terminal-reported light/dark theme'
    if test "$fish_terminal_color_theme" = dark
        set -g fish_color_command (strip_hash $DARK_CONSTANT_NUMERIC)
        set -g fish_color_comment (strip_hash $DARK_COMMENT)
        set -g fish_color_quote (strip_hash $DARK_STRING)
        set -g fish_color_escape (strip_hash $DARK_ESCAPED_CHAR)
        set -g fish_color_param (strip_hash $DARK_KEYWORD_OR_VARIABLE)
        set -g fish_color_keyword (strip_hash $DARK_CONTROL_FLOW)
        set -g fish_color_operator (strip_hash $DARK_CONTROL_FLOW)
        set -g fish_color_valid_path (strip_hash $DARK_KEYWORD_OR_VARIABLE)
        set -g fish_color_error (strip_hash $DARK_ERROR)
        set -g fish_color_autosuggestion (strip_hash $DARK_SUGGESTION)
    else
        set -g fish_color_command (strip_hash $LIGHT_CONSTANT_NUMERIC)
        set -g fish_color_comment (strip_hash $LIGHT_COMMENT)
        set -g fish_color_quote (strip_hash $LIGHT_STRING)
        set -g fish_color_escape (strip_hash $LIGHT_ESCAPED_CHAR)
        set -g fish_color_param (strip_hash $LIGHT_KEYWORD_OR_VARIABLE)
        set -g fish_color_keyword (strip_hash $LIGHT_CONTROL_FLOW)
        set -g fish_color_operator (strip_hash $LIGHT_CONTROL_FLOW)
        set -g fish_color_valid_path (strip_hash $LIGHT_KEYWORD_OR_VARIABLE)
        set -g fish_color_error (strip_hash $LIGHT_ERROR)
        set -g fish_color_autosuggestion (strip_hash $LIGHT_SUGGESTION)
    end
end