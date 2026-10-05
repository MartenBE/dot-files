#!/usr/bin/env bash

export VISUAL="nvim"
export EDITOR="${VISUAL}"
export MANPAGER="nvim -c 'Man!'"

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