#!/usr/bin/env zsh

export EDITOR="nvim"
export MANPAGER="nvim -c 'Man!'"

# https://specifications.freedesktop.org/basedir/latest/
export XDG_CONFIG_HOME="${HOME}/.config"
export XDG_CACHE_HOME="${HOME}/.cache"
export XDG_DATA_HOME="${HOME}/.local/share"
export XDG_STATE_HOME="${HOME}/.local/state"

export HISTFILE="${XDG_CACHE_HOME}/.zsh_history"
export HISTSIZE="1000000"
export SAVEHIST="${HISTSIZE}"

# Prefer user-installed binaries over system ones.
export PATH="${HOME}/.local/bin:${HOME}/bin:${PATH}"

# Colors Based on
#   - /usr/share/code/resources/app/extensions/theme-defaults/themes/dark_vs.json
#   - /usr/share/code/resources/app/extensions/theme-defaults/themes/dark_plus.json
#   - /usr/share/code/resources/app/extensions/theme-defaults/themes/dark_modern.json

BLUE="#0000ff"
GREEN="#00ff00"
RED="#ff0000"

DARK_BACKGROUND="#1f1f1f" # vscBack
DARK_CLASS_OR_OBJECT_OR_TYPE="#4ec9b0" # vscBlueGreen
DARK_COMMENT="#6a9955" # vscGreen
DARK_CONSTANT_NUMERIC="#b5cea8" # vscLightGreen
DARK_CONSTANT_OR_ENUM="#4fc1ff" # vscAccentBlue
DARK_CONTROL_FLOW="#c586c0" # vscPink
DARK_ERROR="#f44747" # vscRed
DARK_ESCAPED_CHAR="#d7ba7d" # vscYellowOrange
DARK_FOREGROUND="#d4d4d4" # vscFront
DARK_HYPERLINK="#18a2fe" # vscMediumBlue
DARK_KEYWORD_OR_VARIABLE="#569cd6" # vscBlue
DARK_STRING="#ce9178" # vscOrange
DARK_SUGGESTION="#6a6a6a" # vscSuggestion

LIGHT_BACKGROUND="#ffffff" # vscBack
LIGHT_CLASS_OR_OBJECT_OR_TYPE="#16825d" # vscBlueGreen
LIGHT_COMMENT="#008000" # vscGreen
LIGHT_CONSTANT_NUMERIC="#098658" # vscLightGreen
LIGHT_CONSTANT_OR_ENUM="#4fc1ff" # vscAccentBlue
LIGHT_CONTROL_FLOW="#af00db" # vscPink
LIGHT_ERROR="#ff0000" # vscRed
LIGHT_ESCAPED_CHAR="#800000" # vscYellowOrange
LIGHT_FOREGROUND="#343434" # vscFront
LIGHT_HYPERLINK="#18a2fe" # vscMediumBlue
LIGHT_KEYWORD_OR_VARIABLE="#0000ff" # vscBlue
LIGHT_STRING="#c72e0f" # vscOrange
LIGHT_SUGGESTION="#868686" # vscSuggestion