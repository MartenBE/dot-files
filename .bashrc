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

# FZF ##########################################################################

export FZF_DEFAULT_COMMAND="fd --hidden --no-ignore --type f"
export FZF_DEFAULT_OPTS="--preview 'bat --color=always {}'"

# User specific aliases and functions ##########################################

alias cat='bat --theme "Visual Studio Dark+"'
alias ls='ls --color=auto'
alias ll='ls --all --human-readable -l --indicator-style=slash --hide-control-chars -v'
alias lll='ll --time-style="+%a %_d %b %Y %_H:%M:%S"'
alias tree='tree -a'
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
