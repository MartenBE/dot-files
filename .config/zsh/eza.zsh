#!/usr/bin/env zsh

# motd
# env
# options
# keymaps
# autocompletion
# starship
# zoxide
# fzf
# EZA

# https://the.exa.website/docs/colour-themes
# https://github.com/eza-community/eza/blob/main/man/eza_colors.5.md
# https://en.wikipedia.org/wiki/ANSI_escape_code

# Configure eza/exa colors to shades of grey instead of distracting bright colors
EZA_COLORS=""
EZA_COLORS+="lc=38;5;239:lm=38;5;239:" # darker number of links
EZA_COLORS+="sn=38;5;29:sb=38;5;100:" # darker and better contrast for file size
EZA_COLORS+="uu=38;5;239:gu=38;5;239:" # darker username & group
EZA_COLORS+="da=38;5;243:" # darker timestamp

# Darker permissions (shades of grey)
EZA_COLORS+="ur=38;5;240:uw=38;5;244:ux=38;5;248:ue=38;5;248:" # user permissions
EZA_COLORS+="gr=38;5;240:gw=38;5;244:gx=38;5;248:" # group permissions
EZA_COLORS+="tr=38;5;240:tw=38;5;244:tx=38;5;248:" # other permissions
EZA_COLORS+="xa=38;5;24:" # xattr marker ('@')
EZA_COLORS+="xx=38;5;240:" # punctuation ('-')

# Color file sizes by order of magnitude
EZA_COLORS+="nb=38;5;239:" #  0  -> <1KB : grey
EZA_COLORS+="nk=38;5;29:uk=38;5;100:" # 1KB -> <1MB : green
EZA_COLORS+="nm=38;5;26:um=38;5;32:" # 1MB -> <1GB : blue
EZA_COLORS+="ng=38;5;130:ug=1;38;5;166:" # 1GB -> <1TB : orange
EZA_COLORS+="nt=38;5;160:ut=1;38;5;197:" # 1TB -> +++  : red

export EZA_COLORS

# Open issues:
# - https://github.com/eza-community/eza/issues/443
# - https://github.com/eza-community/eza/issues/315
# - https://github.com/eza-community/eza/issues/509
# - https://github.com/eza-community/eza/pull/575

# https://github.com/eza-community/eza?tab=readme-ov-file#display-options
EZA_COMMON_DISPLAY="--hyperlink --icons"
# https://github.com/eza-community/eza?tab=readme-ov-file#filtering-options
EZA_COMMON_FILTERING="--group-directories-first"
# https://github.com/eza-community/eza?tab=readme-ov-file#long-view-options
EZA_COMMON_LONG="--binary --extended --git --git-repos --group --header --links --time-style \"+%a %_d %b %Y %R\""

alias ll="eza ${EZA_COMMON_DISPLAY} ${EZA_COMMON_FILTERING} ${EZA_COMMON_LONG} --long --all"
alias ls="eza ${EZA_COMMON_DISPLAY} ${EZA_COMMON_FILTERING}"
alias lt="eza ${EZA_COMMON_DISPLAY} ${EZA_COMMON_LONG} --long --all --tree"
alias tree="eza ${EZA_COMMON_DISPLAY} --tree"