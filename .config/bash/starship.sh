#!/usr/bin/env bash

if [[ "${TERM_PROGRAM}" == "WezTerm" ]]; then
    # Support for semantic zones
    # https://github.com/NixOS/nixpkgs/issues/450347
    wezterm_shell_integration_file="${WEZTERM_EXECUTABLE_DIR}/../etc/profile.d/wezterm.sh"
    if [ -e "${wezterm_shell_integration_file}" ]
    then
        source "${wezterm_shell_integration_file}"
    else
        echo "WARNING: WezTerm shell integration not found!"
    fi
fi

export STARSHIP_CONFIG="${XDG_CONFIG_HOME}/starship/starship.toml" # https://github.com/starship/starship/issues/896
eval "$(starship init bash)"