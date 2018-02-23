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
LIBCLANG_BIN=/usr/lib64/libclang.so
CLANG_BIN=/usr/lib64/clang
export EDITOR
export XDG_CONFIG_HOME
export LIBCLANG_BIN
export CLANG_BIN

# LANG 	Defines all locale settings at once, while allowing further individual customization via the LC_* settings below.
LANG=en_US.UTF-8

# LC_COLLATE 	Define alphabetical ordering of strings. This affects e.g. output of sorted directory listings.
LC_COLLATE=en_US.UTF-8

# LC_CTYPE 	Define the character-handling properties for the system. This determines which characters are seen as alphabetic, numeric, and so on. This also determines the character set used, if applicable.
LC_CTYPE=en_US.UTF-8

# LC_MESSAGES 	Programs' localizations stored in /usr/share/locale/ for applications that use a message-based localization scheme (the majority of GNU programs).
LC_MESSAGES=en_US.UTF-8

# LC_MONETARY 	Defines currency units and formatting of currency-type numeric values.
LC_MONETARY=en_US.UTF-8

# LC_NUMERIC 	Defines formatting of numeric values which aren't monetary. Affects things such as thousand separator and decimal separator.
LC_NUMERIC=en_US.UTF-8

# LC_TIME 	Defines formatting of dates and times.
LC_TIME=en_US.UTF-8

# LC_PAPER 	Defines default paper size.
LC_PAPER=en_US.UTF-8

# LC_ALL 	Overrides all other settings.
# Don't set, bad practice!
