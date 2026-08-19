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

DARK_CLASS_OR_OBJECT_OR_TYPE="#4ec9b0" # vscBlueGreen
DARK_CONSTANT_NUMERIC="#b5cea8" # vscLightGreen
DARK_CONSTANT_OR_ENUM="#4fc1ff" # vscAccentBlue
DARK_ESCAPED_CHAR="#d7ba7d" # vscYellowOrange
DARK_SUGGESTION="#6a6a6a" # vscSuggestion
