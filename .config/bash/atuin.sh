#!/usr/bin/env bash

eval "$(atuin init bash --disable-up-arrow)"

flyline key bind Ctrl+r 'always=runBashCommand(__atuin_widget_run)+submitOrNewline'
