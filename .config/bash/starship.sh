#!/usr/bin/env bash

export STARSHIP_CONFIG="${XDG_CONFIG_HOME}/starship/starship.toml" # https://github.com/starship/starship/issues/896
eval "$(starship init bash)"
