#!/usr/bin/env zsh

# https://thevaluable.dev/zsh-completion-guide-examples/
# https://zsh.sourceforge.io/Doc/Release/Completion-System.html

zmodload zsh/complist # Add support for menu-select.
autoload -Uz compinit
compinit

# Enable caching.
zstyle ':completion:*' use-cache on
zstyle ':completion:*' cache-path "${XDG_CACHE_HOME}/zsh/.zcompcache"

# Also autocomplete hidden files.
_comp_options+=(globdots)

# zstyle ':completion:<function>:<completer>:<command>:<argument>:<tag>' variable value
#
#   - `completion`: String acting as a namespace, to avoid pattern collisions with other scripts also using zstyle.
#   - `<function>`: Apply the style to the completion of an external function or widget.
#   - `<completer>`: Apply the style to a specific completer. We need to drop the underscore from the completer’s name here.
#   - `<command>`: Apply the style to a specific command, like cd, rm, or sed for example.
#   - `<argument>`: Apply the style to the nth option or the nth argument. It’s not available for many styles.
#   - `<tag>`: Apply the style to a specific tag.

# Define completers.
zstyle ':completion:*' completer _extensions _complete _approximate

# Menu for completion.
# `man zshmodules` > "THE ZSH/COMPLIST MODULE" > "menu selection"
# zstyle ':completion:*' menu select
zstyle ':completion:*' menu yes select

# Set colors for completion.
if [ -n "${LS_COLORS}" ]
then
    zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"
fi

# Group entries in completion menu.
zstyle ':completion:*' group-name '' # Without this style, all the group descriptions will be at the top and the matches at the bottom.
zstyle ':completion:*' format '--- %d ---'
zstyle ':completion:*:*:*:*:corrections' format '%F{yellow}--- %d (errors: %e) ---%f'
zstyle ':completion:*:*:*:*:warnings' format '%F{red}--- no matches found ---%f'

# Add descriptive hints to completion options.
zstyle ':completion:*' auto-description 'specify: %d'

# Show prompt if list larger than screen.
zstyle ':completion:*' list-prompt '--- more ---'

# `//` should be treated as `/`.
zstyle ':completion:*' squeeze-slashes true

# Prefer completing for an option instead of a directory stack.
zstyle ':completion:*' complete-options true

# Sort directories first.
zstyle ':completion:*' list-dirs-first true

# Enable caching.
zstyle ':completion:*' use-cache on
zstyle ':completion:*' cache-path "${XDG_CACHE_HOME}/zsh/.zcompcache"

# Many commands show descriptions for options.
zstyle ':completion:*' verbose true

# ???
zstyle ':completion:*' show-completer true

# Ctrl-Space to complete the current word.
bindkey '^@' complete-word
