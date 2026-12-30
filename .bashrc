#!/usr/bin/env bash

# `.bashrc` vs `.bash_profile` vs `.profile`: key differences
#
# A major point of confusion is the `.bashrc` versus `.bash_profile` debate,
# with `.profile` adding a third option. The following table compares the main
# configuration files so you can decide where each setting belongs.
#
# File              Shell type      When it runs        Typical use case
# ----------------  -------------   ---------------     -----------------------
# /etc/bash.bashrc  System-wide     Every user’s        Default aliases and
# (Debian/Ubuntu)                   interactive,        functions for all users
# or /etc/bashrc                    non-login shell     on the system.
# (RHEL/Fedora)
# ~/.bashrc         User-specific   A user’s            The main file for
#                                   interactive,        personal aliases,
#                                   non-login           functions, and prompt
#                                   shells              customizations.
# ~/.bash_profile   User-specific   A user’s login      Environment variables
#                                   shell               and commands that
#                                                       should run once per
#                                                       session.
# ~/.profile        User-specific   Fallback for        A more generic version
#                                   ~/.bash_profile     usable by other shells,
#                                                       not just Bash.
#
# For day-to-day terminal customizations like aliases and prompt settings,
# `~/.bashrc` is the correct file to edit. For variables and commands that only
# need to be set once at login, use `~/.bash_profile` or `~/.profile`.

################################################################################

# Reload using `exec bash`

# Must be first as the files below use what it loads (e.g. `flyline`).
source "${HOME}/.config/bash/imports.sh"

source "${HOME}/.config/bash/env.sh"
source "${HOME}/.config/bash/functions-and-aliases.sh"

source "${HOME}/.config/bash/atuin.sh"
source "${HOME}/.config/bash/devenv.sh"
source "${HOME}/.config/bash/eza.sh"
source "${HOME}/.config/bash/fzf.sh"
source "${HOME}/.config/bash/python.sh"
source "${HOME}/.config/bash/starship.sh"
source "${HOME}/.config/bash/zoxide.sh"

# # Must be last as it overrides some of the above settings.
source "${HOME}/.config/bash/colors.sh"
source "${HOME}/.config/bash/flyline.sh"
