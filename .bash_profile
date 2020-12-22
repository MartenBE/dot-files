# .bash_profile

# Get the aliases and functions
if [ -f ~/.bashrc ]; then
    . ~/.bashrc
fi

# User specific environment and startup programs

PATH=$PATH:$HOME/.local/bin:$HOME/bin
export PATH

EDITOR=nvim
XDG_CONFIG_HOME=~/.config
export EDITOR
export XDG_CONFIG_HOME

HISTFILESIZE=1000000000
HISTSIZE=1000000

LANG=en_US.UTF-8            # LANG Defines all locale settings at once, while allowing further individual customization via the LC_* settings below.
LC_COLLATE=en_US.UTF-8      # LC_COLLATE Define alphabetical ordering of strings. This affects e.g. output of sorted directory listings.
LC_CTYPE=en_US.UTF-8        # LC_CTYPE Define the character-handling properties for the system. This determines which characters are seen as alphabetic, numeric, and so on. This also determines the character set used, if applicable.
LC_MEASUREMENT=nl_BE.UTF-8
LC_MESSAGES=en_US.UTF-8     # LC_MESSAGES Programs' localizations stored in /usr/share/locale/ for applications that use a message-based localization scheme (the majority of GNU programs).
LC_MONETARY=nl_BE.UTF-8     # LC_MONETARY Defines currency units and formatting of currency-type numeric values.
LC_NUMERIC=en_US.UTF-8      # LC_NUMERIC Defines formatting of numeric values which aren't monetary. Affects things such as thousand separator and decimal separator.
LC_TIME=nl_BE.UTF-8         # LC_TIME Defines formatting of dates and times.
LC_PAPER=nl_BE.UTF-8        # LC_PAPER Defines default paper size.
# LC_ALL 	Overrides all other settings. Don't set, bad practice!
# KDE: Delete ~/.config/plasma-locale-settings.sh

################################################################################

ctmux() {
    if [[ -z $@ ]]
    then
        echo "No hosts given"
        return 1
    fi

    TMUX_SESSION=mssh
    tmux new-session -s $TMUX_SESSION -d
    tmux send-keys -t $TMUX_SESSION "ssh $1" C-m

    for h in ${@:2}
    do
        tmux split-window -h -t $TMUX_SESSION
        tmux select-layout -t $TMUX_SESSION tiled
        tmux send-keys -t $TMUX_SESSION "ssh $h" C-m
    done

    tmux set-window-option synchronize-panes on
    tmux attach -t $TMUX_SESSION
}

export -f ctmux

diag() {
    TMUX_SESSION=diag
    tmux new-session -s $TMUX_SESSION -d
    tmux send-keys -t $TMUX_SESSION "htop" C-m
    tmux split-window -v -t $TMUX_SESSION "watch -n 1 sensors"
    tmux split-window -h -t $TMUX_SESSION "watch -n 1 df -h"
    tmux select-pane -t 0
    tmux attach -t $TMUX_SESSION
}

export -f diag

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

