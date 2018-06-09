# .bashrc

# Source global definitions
if [ -f /etc/bashrc ]
then
    . /etc/bashrc
fi

# Uncomment the following line if you don't like systemctl's auto-paging feature:
# export SYSTEMD_PAGER=

# User specific aliases and functions

if [ -f `which powerline-daemon` ]
then
    powerline-daemon -q
    POWERLINE_BASH_CONTINUATION=1
    POWERLINE_BASH_SELECT=1

    if [ -f /usr/lib/python3.6/site-packages/powerline/bindings/bash/powerline.sh ] # Arch
    then
        . /usr/lib/python3.6/site-packages/powerline/bindings/bash/powerline.sh
    elif [ -f /usr/share/powerline/bash/powerline.sh ] # Fedora
    then
        . /usr/share/powerline/bash/powerline.sh
    elif [ -f /usr/share/powerline/bindings/bash/powerline.sh ] # Ubuntu
    then
        . /usr/share/powerline/bindings/bash/powerline.sh
    else
        echo "Could not find powerline.sh"
    fi
fi

alias ls='ls --color=auto'
alias ll='ls -la'

