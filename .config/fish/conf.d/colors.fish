#!/usr/bin/env fish

# Based on https://github.com/Mofiqul/vscode.nvim/blob/main/lua/vscode/colors.lua.

function apply_syntax_colors --on-variable fish_terminal_color_theme --description 'Sync fish syntax-highlighting colors with the terminal-reported light/dark theme'
    if test "$fish_terminal_color_theme" = dark
        set -g fish_color_command $DARK_CONSTANT_NUMERIC
        set -g fish_color_comment $DARK_COMMENT
        set -g fish_color_quote $DARK_STRING
        set -g fish_color_escape $DARK_ESCAPED_CHAR
        set -g fish_color_param $DARK_KEYWORD_OR_VARIABLE
        set -g fish_color_keyword $DARK_CONTROL_FLOW
        set -g fish_color_operator $DARK_CONTROL_FLOW
        set -g fish_color_valid_path $DARK_KEYWORD_OR_VARIABLE --underline
        set -g fish_color_error $DARK_ERROR
        set -g fish_color_autosuggestion $DARK_SUGGESTION

        # set -g fish_pager_color_completion $DARK_FOREGROUND
        # set -g fish_pager_color_description $DARK_SUGGESTION
        # set -g fish_pager_color_prefix $DARK_KEYWORD_OR_VARIABLE --bold
        # set -g fish_pager_color_selected_background --background=$DARK_BACKGROUND
    else
        set -g fish_color_command '#098658' # constant.numeric
        set -g fish_color_comment '#008000' # comment
        set -g fish_color_quote '#a31515' # string
        set -g fish_color_escape '#ee0000' # constant.character.escape
        set -g fish_color_param '#0000ff' # keyword / variable.language
        set -g fish_color_keyword '#af00db' # keyword.control
        set -g fish_color_operator '#af00db' # keyword.control
        set -g fish_color_valid_path '#0000ff' --underline
        set -g fish_color_error '#f85149' # errorForeground (same red in every VS Code theme)
        set -g fish_color_autosuggestion '#767676' # input.placeholderForeground
    end
end