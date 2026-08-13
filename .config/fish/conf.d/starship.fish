#!/usr/bin/env fish

# https://github.com/starship/starship/issues/896
set -gx STARSHIP_CONFIG "$XDG_CONFIG_HOME/starship/starship.toml" 

starship init fish | source
