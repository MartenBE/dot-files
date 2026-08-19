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