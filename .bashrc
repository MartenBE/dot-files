# .bashrc is executed for an interactive non-login shell.
#
# Put the commands that should run every time you launch a new shell in this
# file. Aliases and functions are put into .bashrc to ensure that these are
# loaded every time a shell is launched from within the existing environment.

# Source global definitions ####################################################

if [ -f /etc/bashrc ]
then
    . /etc/bashrc
fi

# Powerline ####################################################################

# https://powerline.readthedocs.io/en/latest/usage/shell-prompts.html#bash-prompt
if command -v powerline-daemon &> /dev/null
then
    powerline-daemon -q
    POWERLINE_BASH_CONTINUATION=1
    POWERLINE_BASH_SELECT=1
    POWERLINE_BASH_LOCATION=/usr/share/powerline/bash/powerline.sh

    if [ -f "$POWERLINE_BASH_LOCATION" ]
    then
        . "$POWERLINE_BASH_LOCATION"
    else
        echo "ERROR: Could not find $POWERLINE_BASH_LOCATION"
    fi
else
    echo "ERROR: powerline-daemon not found"
fi

# Gromit-MPX ####################################################################

# https://github.com/bk138/gromit-mpx/issues/95
# https://bugzilla.redhat.com/show_bug.cgi?id=1963702

unset GDK_CORE_DEVICE_EVENTS

# FZF ##########################################################################

export FZF_DEFAULT_COMMAND="fd --hidden --no-ignore --type f"
export FZF_DEFAULT_OPTS="--preview 'bat --color=always {}'"

# EZA ###########################################################################

#
# https://the.exa.website/docs/colour-themes
# https://github.com/eza-community/eza/blob/main/man/eza_colors.5.md
# https://en.wikipedia.org/wiki/ANSI_escape_code
#

# Config eza/exa colors to shades of grey instead of a distractful bright colors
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
EZA_COLORS+="nb=38;5;239:"                #  0  -> <1KB : grey
EZA_COLORS+="nk=38;5;29:uk=38;5;100:"     # 1KB -> <1MB : green
EZA_COLORS+="nm=38;5;26:um=38;5;32:"      # 1MB -> <1GB : blue
EZA_COLORS+="ng=38;5;130:ug=38;5;166;1:"  # 1GB -> <1TB : orange
EZA_COLORS+="nt=38;5;160:ut=38;5;197;1:"  # 1TB -> +++  : red

export EZA_COLORS

# Open issues:
#
# - https://github.com/eza-community/eza/issues/443
# - https://github.com/eza-community/eza/issues/315
# - https://github.com/eza-community/eza/issues/509
# - https://github.com/eza-community/eza/pull/575
#

# Python #######################################################################

export PYTHONSTARTUP=$HOME/.config/python/startup.py

# User specific aliases and functions ##########################################

alias cat='bat'
alias ls='ls --color=auto'
alias eza='eza --all --long --binary --group --header --links --classify --time-style "+%a %_d %b %Y %R" --group-directories-first --git --git-repos-no-status'
alias ll='eza --all' # Second --all gives additional info
alias tree='eza --tree'
# alias ll='ls --all --human-readable -l --indicator-style=slash --hide-control-chars -v'
# alias tree='tree -a'
alias less='less --RAW-CONTROL-CHARS'
alias dd='dd status=progress'
alias df='df --print-type --human-readable --exclude-type tmpfs --exclude-type devtmpfs --local'
alias showdisks='ls -l /dev/disk/by-id'
alias pubip='curl icanhazip.com'
alias update='source ~/scripts/update.sh'
alias updatedockercompose='source ~/scripts/update-docker-compose.sh'
alias yt-dlp='yt-dlp --write-subs'
alias temps='watch -n 1 sensors'
alias ping='ping -t 88' # People seeing my pings won't be able to guess my OS

chmodf() {
    find $2 -type f -exec chmod $1 {} \;
}

export -f chmodf

chmodd() {
    find $2 -type d -exec chmod $1 {} \;
}

export -f chmodd

backup() {
    # Don't forget the trailing slash (/) for rsync!
    mkdir -p $2
    rsync -avn --progress $1 $2

    echo "Is this OK? (y/N): "

    read

    if [ "$REPLY" != "y" ]
    then
        return
    fi

    rsync -av --progress $1 $2
}

export -f backup
