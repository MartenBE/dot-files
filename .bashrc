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

# User specific aliases and functions ##########################################

alias ls='ls --color=auto'
alias ll='ls -lhpqav'
alias less='less -R'
alias dd='dd status=progress '
alias showdisks="ls -l /dev/disk/by-id"
alias pubip="curl ipinfo.io/ip"
alias updatedockercompose="sudo docker-compose pull && sudo docker-compose up --detach --build --remove-orphans && sudo docker-compose ps --all"
alias update='sudo dnf update --refresh; flatpak update'
alias serverupdate='sudo dnf update --refresh --exclude=kernel*; flatpak update'
alias fl-nvim='flatpak run io.neovim.nvim'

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
