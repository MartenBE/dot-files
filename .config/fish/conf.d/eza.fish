#!/usr/bin/env fish

# https://the.exa.website/docs/colour-themes
# https://github.com/eza-community/eza/blob/main/man/eza_colors.5.md
# https://en.wikipedia.org/wiki/ANSI_escape_code

# Configure eza/exa colors to shades of grey instead of distracting bright colors

set -g eza_color_list

set -ga eza_color_list 'lc=38;5;239' 'lm=38;5;239' # darker number of links
set -ga eza_color_list 'sn=38;5;29' 'sb=38;5;100' # darker and better contrast for file size
set -ga eza_color_list 'uu=38;5;239' 'gu=38;5;239' # darker username & group
set -ga eza_color_list 'da=38;5;243' # darker timestamp

# Darker permissions (shades of grey)
set -ga eza_color_list 'ur=38;5;240' 'uw=38;5;244' 'ux=38;5;248' 'ue=38;5;248' # user permissions
set -ga eza_color_list 'gr=38;5;240' 'gw=38;5;244' 'gx=38;5;248' # group permissions
set -ga eza_color_list 'tr=38;5;240' 'tw=38;5;244' 'tx=38;5;248' # other permissions
set -ga eza_color_list 'xa=38;5;24' # xattr marker ('@')
set -ga eza_color_list 'xx=38;5;240' # punctuation ('-')

# Color file sizes by order of magnitude
set -ga eza_color_list 'nb=38;5;239' #  0  -> <1KB : grey
set -ga eza_color_list 'nk=38;5;29' 'uk=38;5;100' # 1KB -> <1MB : green
set -ga eza_color_list 'nm=38;5;26' 'um=38;5;32' # 1MB -> <1GB : blue
set -ga eza_color_list 'ng=38;5;130' 'ug=1;38;5;166' # 1GB -> <1TB : orange
set -ga eza_color_list 'nt=38;5;160' 'ut=1;38;5;197' # 1TB -> +++  : red

set -gx EZA_COLORS (string join ':' $eza_color_list)

# Open issues:
# - https://github.com/eza-community/eza/issues/443
# - https://github.com/eza-community/eza/issues/315
# - https://github.com/eza-community/eza/issues/509
# - https://github.com/eza-community/eza/pull/575

# https://github.com/eza-community/eza?tab=readme-ov-file#display-options
set -g eza_common_display --hyperlink --icons
# https://github.com/eza-community/eza?tab=readme-ov-file#filtering-options
set -g eza_common_filtering --group-directories-first
# https://github.com/eza-community/eza?tab=readme-ov-file#long-view-options
set -g eza_common_long --binary --extended --git --git-repos --group --header --links --time-style '+%a %_d %b %Y %R'

function ll --wraps eza --description 'eza long listing, all files'
    eza $eza_common_display $eza_common_filtering $eza_common_long --long --all $argv
end

function ls --wraps eza --description 'eza short listing'
    eza $eza_common_display $eza_common_filtering $argv
end

function lt --wraps eza --description 'eza long tree, all files'
    eza $eza_common_display $eza_common_long --long --all --tree $argv
end

function tree --wraps eza --description 'eza tree'
    eza $eza_common_display --tree $argv
end
