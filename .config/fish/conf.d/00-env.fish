#!/usr/bin/env fish

set -gx EDITOR 'nvim'
set -gx MANPAGER "nvim -c 'Man!'"

# https://specifications.freedesktop.org/basedir/latest/
set -gx XDG_CONFIG_HOME "$HOME/.config"
set -gx XDG_CACHE_HOME "$HOME/.cache"
set -gx XDG_DATA_HOME "$HOME/.local/share"
set -gx XDG_STATE_HOME "$HOME/.local/state"

fish_add_path --prepend --path "$HOME/.local/bin" "$HOME/bin"

# Colors Based on
#   - /usr/share/code/resources/app/extensions/theme-defaults/themes/dark_vs.json
#   - /usr/share/code/resources/app/extensions/theme-defaults/themes/dark_plus.json
#   - /usr/share/code/resources/app/extensions/theme-defaults/themes/dark_modern.json

set -gx BLUE '#0000ff'
set -gx GREEN '#00ff00'
set -gx RED '#ff0000'

set -gx DARK_BACKGROUND '#1f1f1f' # vscBack
set -gx DARK_CLASS_OR_OBJECT_OR_TYPE '#4ec9b0' # vscBlueGreen
set -gx DARK_COMMENT '#6a9955' # vscGreen
set -gx DARK_CONSTANT_NUMERIC '#b5cea8' # vscLightGreen
set -gx DARK_CONSTANT_OR_ENUM '#4fc1ff' # vscAccentBlue
set -gx DARK_CONTROL_FLOW '#c586c0' # vscPink
set -gx DARK_ERROR '#f44747' # vscRed
set -gx DARK_ESCAPED_CHAR '#d7ba7d' # vscYellowOrange
set -gx DARK_FOREGROUND '#d4d4d4' # vscFront
set -gx DARK_HYPERLINK '#18a2fe' # vscMediumBlue
set -gx DARK_KEYWORD_OR_VARIABLE '#569cd6' # vscBlue
set -gx DARK_STRING '#ce9178' # vscOrange
set -gx DARK_SUGGESTION '#6a6a6a' # vscSuggestion

set -gx LIGHT_BACKGROUND '#ffffff' # vscBack
set -gx LIGHT_CLASS_OR_OBJECT_OR_TYPE '#16825d' # vscBlueGreen
set -gx LIGHT_COMMENT '#008000' # vscGreen
set -gx LIGHT_CONSTANT_NUMERIC '#098658' # vscLightGreen
set -gx LIGHT_CONSTANT_OR_ENUM '#4fc1ff' # vscAccentBlue
set -gx LIGHT_CONTROL_FLOW '#af00db' # vscPink
set -gx LIGHT_ERROR '#ff0000' # vscRed
set -gx LIGHT_ESCAPED_CHAR '#800000' # vscYellowOrange
set -gx LIGHT_FOREGROUND '#343434' # vscFront
set -gx LIGHT_HYPERLINK '#18a2fe' # vscMediumBlue
set -gx LIGHT_KEYWORD_OR_VARIABLE '#0000ff' # vscBlue
set -gx LIGHT_STRING '#c72e0f' # vscOrange
set -gx LIGHT_SUGGESTION '#868686' # vscSuggestion
