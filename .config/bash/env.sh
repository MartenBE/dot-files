#!/usr/bin/env bash

export VISUAL="nvim"
export EDITOR="${VISUAL}"
export PAGER="ov --quit-if-one-screen"

# OV uses 20% of the terminal width for the sidebar by default,
# so we set MANWIDTH to 80% of the terminal width.
export MANWIDTH=$(( $(tput cols) * 80 / 100 )) 
export MANPAGER="ov --view-mode man --sidebar-mode sections"

# https://specifications.freedesktop.org/basedir/latest/
export XDG_CONFIG_HOME="${HOME}/.config"
export XDG_CACHE_HOME="${HOME}/.cache"
export XDG_DATA_HOME="${HOME}/.local/share"
export XDG_STATE_HOME="${HOME}/.local/state"

export HISTCONTROL="ignoredups:ignorespace"
export HISTFILE="${XDG_CACHE_HOME}/.bash_history"
export HISTFILESIZE="1000000"
export HISTTIMEFORMAT="%F %T "

# Prefer user-installed binaries over system ones.
export PATH="${HOME}/.local/bin:${HOME}/bin:${PATH}"
