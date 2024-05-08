# .bash_profile is read and executed when Bash is invoked as an interactive
# login shell.
#
# Use .bash_profile to run commands that should run only once, such as
# customizing the $PATH environment variable. Generally, environment variables
# are put into .bash_profile. Since the interactive login shell is the first
# shell, all the default settings required for the environment setup are put in
# .bash_profile. Consequently,  they are set only once but inherited in all
# child shells.

# Get the aliases and functions
if [ -f ~/.bashrc ]; then
    . ~/.bashrc
fi

export PATH=$PATH:$HOME/.local/bin:$HOME/bin
export EDITOR=nvim
export XDG_CONFIG_HOME=~/.config
export CC=/usr/bin/clang
export CXX=/usr/bin/clang++
export HISTFILESIZE=1000000000
export HISTSIZE=1000000
export HISTCONTROL=ignorespace
export HISTTIMEFORMAT="%F %T "

export LANG=en_US.UTF-8            # LANG Defines all locale settings at once, while allowing further individual customization via the LC_* settings below.
export LC_COLLATE=en_US.UTF-8      # LC_COLLATE Define alphabetical ordering of strings. This affects e.g. output of sorted directory listings.
export LC_CTYPE=en_US.UTF-8        # LC_CTYPE Define the character-handling properties for the system. This determines which characters are seen as alphabetic, numeric, and so on. This also determines the character set used, if applicable.
export LC_MEASUREMENT=nl_BE.UTF-8
export LC_MESSAGES=en_US.UTF-8     # LC_MESSAGES Programs' localizations stored in /usr/share/locale/ for applications that use a message-based localization scheme (the majority of GNU programs).
export LC_MONETARY=nl_BE.UTF-8     # LC_MONETARY Defines currency units and formatting of currency-type numeric values.
export LC_NUMERIC=en_US.UTF-8      # LC_NUMERIC Defines formatting of numeric values which aren't monetary. Affects things such as thousand separator and decimal separator.
export LC_TIME=nl_BE.UTF-8         # LC_TIME Defines formatting of dates and times.
export LC_PAPER=nl_BE.UTF-8        # LC_PAPER Defines default paper size.
# LC_ALL 	Overrides all other settings. Don't set, bad practice!
# KDE: Delete ~/.config/plasma-locale-settings.sh

