#!/usr/bin/env bash

export VISUAL="nvim"
export EDITOR="${VISUAL}"

# ov can't follow the terminal's light/dark theme by itself, so `~/.config/ov/config.yaml` has a light
# variant (`<view mode>-light`) of every view mode used here. `colors.sh` calls this again with "-light"
# or "" whenever the theme changes.
__export_pagers() {
    OV_VIEW_MODE_SUFFIX="${1:-}" # Also used by functions in `functions-and-aliases.sh`.

    export PAGER="ov --quit-if-one-screen --view-mode general${OV_VIEW_MODE_SUFFIX}"
    export BAT_PAGER="ov --quit-if-one-screen --view-mode bat${OV_VIEW_MODE_SUFFIX}"
    export DELTA_PAGER="${PAGER}" # Otherwise delta uses BAT_PAGER.
    export MANPAGER="ov --view-mode man${OV_VIEW_MODE_SUFFIX} --sidebar-mode sections"
}
__export_pagers

# ov uses 20% of the terminal width for the sidebar by default,
# so we set `MANWIDTH` to 80% of the terminal width.
export MANWIDTH=$(( $(tput cols) * 80 / 100 ))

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
