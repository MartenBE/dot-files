# .bashrc

# Source global definitions ####################################################

if [ -f /etc/bashrc ]
then
    . /etc/bashrc
fi

# Set default C/C++ compiler ###################################################

export CC=/usr/bin/clang
export CXX=/usr/bin/clang++

# Enable history in multiple terminals #########################################

export HISTTIMEFORMAT='%F %T ' # Adds timestamps to history
export HISTCONTROL=ignoredups:erasedups # Avoid duplicates
shopt -s histappend # When the shell exits, append to the history file instead of overwriting it
export PROMPT_COMMAND="${PROMPT_COMMAND:+$PROMPT_COMMAND$'\n'}history -a; history -c; history -r" # After each command, append to the history file and reread it

# Boot tmux each time ##########################################################

# if command -v tmux &> /dev/null && [ -n "$PS1" ] && [[ ! "$TERM" =~ screen ]] && [[ ! "$TERM" =~ tmux ]] && [ -z "$TMUX" ]
# then
#   exec tmux
# fi

# References
#
#     Using bash's command to check for existence of a command
#       - http://man7.org/linux/man-pages/man1/bash.1.html#SHELL_BUILTIN_COMMANDS
#     Why to use command instead of which to check for the existence of commands
#       - https://unix.stackexchange.com/a/85250
#     Using $PS1 to check for interactive shell
#       - https://www.gnu.org/software/bash/manual/html_node/Is-this-Shell-Interactive_003f.html
#     Expected state of $TERM environment variable "for all programs running inside tmux"
#       - http://man7.org/linux/man-pages/man1/tmux.1.html#WINDOWS_AND_PANES

# User specific aliases and functions ##########################################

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
alias ll='ls -lhpqa'
alias dd='dd status=progress '
alias showdisks="ls -l /dev/disk/by-id"
alias bitcoin="bitcoin-chart-cli --hours 14 --currency EUR"
alias monero="bitcoin-chart-cli --coin XMR --hours 14 --currency EUR"
alias coins="bitcoin && monero"
alias contiker="docker run --privileged --rm=true -v ~/git/contiki-marsaele:/home/user/contiki-marsaele -v ~/git/contiki:/home/user/contiki -v ~/git/contiki-ng:/home/user/contiki-ng -e DISPLAY=$DISPLAY -v /tmp/.X11-unix:/tmp/.X11-unix -v /dev/bus/usb:/dev/bus/usb -ti simonduq/contiki-ng"
alias tensorflow="docker run -it tensorflow/tensorflow bash"

export PATH="$HOME/.yarn/bin:$HOME/.config/yarn/global/node_modules/.bin:$PATH"
