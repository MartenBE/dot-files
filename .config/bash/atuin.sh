#!/usr/bin/env bash

eval "$(atuin init bash --disable-up-arrow)"

# atuin looks for themes in ~/.atuin/themes by default. colors.sh picks one with ATUIN_THEME__NAME.
export ATUIN_THEME_DIR="${XDG_CONFIG_HOME}/atuin/themes"

flyline key bind Ctrl+r 'always=runBashCommand(__atuin_widget_run)'
