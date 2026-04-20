#!/usr/bin/env zsh

# MOTD #########################################################################

cat << "EOF"
Readline keybindings:

movement:                           deletion

cp myfolder dir/                    cp myfolder dir/
<------|            C-a (line)      -------|            C-u (line)
   <---|            M-b (word)         ----|            C-w (word)
      <|            C-b (char)             |---         M-d
       |>           C-f (char)             |---         M-backspace (word boundary)
       |-->         M-f (word)             |--------    C-k (line)
       |------->    C-e (line)             |            C-d (char)

EOF

# Secrets ######################################################################

SECRETS_FILE="${HOME}/secrets.env"

if [ -f "${SECRETS_FILE}" ]
then
    # Keep secrets file private.
    chmod 600 "${SECRETS_FILE}"

    set -o allexport
    source "${SECRETS_FILE}"
    set +o allexport
fi

# Exports ######################################################################

export EDITOR="nvim"
export MANPAGER="nvim -c 'Man!'"
export XDG_CONFIG_HOME="${HOME}/.config"
export XDG_CACHE_HOME="${HOME}/.cache"

# Prefer user-installed binaries over system ones.
export PATH="${HOME}/.local/bin:${HOME}/bin:${PATH}"

# Settings #####################################################################

# Options
setopt CORRECT # Ask to correct command if typo detected
setopt HIST_FIND_NO_DUPS # skip duplicates when searching history
setopt HIST_IGNORE_DUPS # don’t store duplicate lines
setopt HIST_IGNORE_SPACE # Ignore commands that start with a space
setopt HIST_REDUCE_BLANKS # trim superfluous spaces
setopt INC_APPEND_HISTORY # Writes each command to history immediately after execution
setopt INTERACTIVE_COMMENTS # Allow comments in interactive shell
setopt SHARE_HISTORY # Merges history between running sessions in memory

# History
export HISTFILE="${XDG_CACHE_HOME}/.zsh_history"
export HISTSIZE="1000000"
export SAVEHIST="${HISTSIZE}"

# Autocompletion setup #########################################################

# https://thevaluable.dev/zsh-completion-guide-examples/
# https://zsh.sourceforge.io/Doc/Release/Completion-System.html
zmodload zsh/complist
zstyle :compinstall filename "${HOME}/.zshrc"
autoload -Uz compinit
compinit -d "${XDG_CACHE_HOME}/zsh/.zcompdump"

# Also autocomplete hidden files
_comp_options+=(globdots)

# Define completers
zstyle ':completion:*' completer _extensions _complete _approximate

# Menu for completion
zstyle ':completion:*' menu select

# Same colors as `ls` in completion menu if available
if [ -n "${LS_COLORS}" ]
then
    zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"
fi

# Group entries in completion menu
zstyle ':completion:*' group-name ''
zstyle ':completion:*' format '--- %d ---'
zstyle ':completion:*:*:*:*:descriptions' format '%F{green}--- %d ---%f'
zstyle ':completion:*:*:*:*:messages' format '%F{purple}--- %d ---%f'
zstyle ':completion:*:*:*:*:corrections' format '%F{yellow}--- %d (errors: %e) ---%f'
zstyle ':completion:*:*:*:*:warnings' format '%F{red}--- no matches found ---%f'

# Show prompt if list larger than screen
zstyle ':completion:*' list-prompt '--- more ---'

# `//` should be treated as `/`
zstyle ':completion:*' squeeze-slashes true

# Prefer completing for an option instead of a directory stack
zstyle ':completion:*' complete-options true

# Enable caching
zstyle ':completion:*' use-cache on
zstyle ':completion:*' cache-path "${XDG_CACHE_HOME}/zsh/.zcompcache"

# Enable C-x C-e to edit a command in $EDITOR
autoload -U edit-command-line
# Emacs style
zle -N edit-command-line
bindkey '^xe' edit-command-line
bindkey '^x^e' edit-command-line
# Vi style:
# zle -N edit-command-line
# bindkey -M vicmd v edit-command-line

# Undo
bindkey '^z' undo

# Accept autosuggestions
bindkey '^[l' autosuggest-accept

# Magic key: processes wildcards, variables, !! to their expanded form. If you
# set this to ' ' (space), it will almost like it expands automatically during
# regular CLI use. Tab is default.
#
# bindkey ' ' magic-space

# Colors #######################################################################

# Based on
#   - /usr/share/code/resources/app/extensions/theme-defaults/themes/dark_vs.json
#   - /usr/share/code/resources/app/extensions/theme-defaults/themes/dark_plus.json
#   - /usr/share/code/resources/app/extensions/theme-defaults/themes/dark_modern.json

BLUE="#0000ff"
GREEN="#00ff00"
RED="#ff0000"

BACKGROUND="#1f1f1f"
CLASS_OR_OBJECT_OR_TYPE="#4ec9b0"
COMMENT="#6a9955"
CONSTANT_NUMERIC="#b5cea8"
CONSTANT_OR_ENUM="#4fc1ff"
CONTROL_FLOW="#c586c0"
ERROR="#f85149"
ESCAPED_CHAR="#d7ba7d"
FOREGROUND="#cccccc"
HYPERLINK="#4daafc"
KEYWORD_OR_VARIABLE="#569cd6"
STRING="#ce9178"
SUGGESTION="#888888"

# Starship #####################################################################

# Support for semantic zones
# https://github.com/NixOS/nixpkgs/issues/450347
# wezterm_shell_integration_file="$(nix path-info nixpkgs#wezterm)/etc/profile.d/wezterm.sh" # Needs internet connection.
wezterm_shell_integration_file="${WEZTERM_EXECUTABLE_DIR}/../etc/profile.d/wezterm.sh"
if [ -e "${wezterm_shell_integration_file}" ]
then
    source "${wezterm_shell_integration_file}"
else
    echo "WARNING: WezTerm shell integration not found!"
fi

export STARSHIP_CONFIG="${XDG_CONFIG_HOME}/starship/starship.toml" # https://github.com/starship/starship/issues/896
eval "$(starship init zsh)"

# Zoxide #######################################################################

# For completions to work, the following line must be added after compinit is called.
eval "$(zoxide init zsh)"

# Fzf ##########################################################################

eval "$(fzf --zsh)"

export FZF_DEFAULT_OPTS="--no-height --reverse"

# https://github.com/junegunn/fzf/issues/1839
#
# 5x definition of command:
# - Using it as a command
# - Ctrl+T # files or directories
# - Alt+C # change directory
# - cat **<Tab> # files and directories
# - cd **<Tab> # directories

FZF_FD_OPTS="--hidden --follow --exclude '.git'"
# export FZF_DEFAULT_COMMAND= `| fzf` can also work on a list of strings that aren't files

# Using `${=VAR}` to split the string into words according to https://stackoverflow.com/questions/6715388/variable-expansion-is-different-in-zsh-from-that-in-bash

export FZF_CTRL_T_COMMAND="fd ${=FZF_FD_OPTS}"
export FZF_ALT_C_COMMAND="fd --type d ${=FZF_FD_OPTS}"

_fzf_compgen_path() {
    fd ${=FZF_FD_OPTS} . "${1}"
}

_fzf_compgen_dir() {
    fd --type d ${=FZF_FD_OPTS} . "${1}"
}

export FZF_CTRL_R_OPTS="--no-sort"

# EZA ##########################################################################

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

# Python #######################################################################

export PYTHONSTARTUP="${HOME}/.config/python/startup.py"

# Devenv #######################################################################

eval "$(devenv hook zsh)"

# Atuin ########################################################################

eval "$(atuin init zsh --disable-up-arrow)"

# Bat ##########################################################################

# https://github.com/sharkdp/bat/commit/25083232640dfe06334c929cb16333a9bd873195
# Mentioned here for reference, so it is easily found when I want to customize the colors of other tools as well to match.
BAT_GRID_COLOR="#444444"

# User specific aliases and functions ##########################################

# Don't use source unless necessary. When you use source, the script is executed
# in the current shell environment instead of in a new subshell. This means any
# commands in script.sh will directly affect the current shell, including
# options like set -e. This could terminate the terminal if an error occurs.

alias cat='bat'
alias cd='z'
alias dd='dd status=progress'
alias df='duf --hide special --hide-mp /nix/store'
alias disks='ls -l /dev/disk/by-id'
alias du='dua'
alias gitd='git diff | delta'
alias gitds='git diff | delta --side-by-side'
alias gitg='git-graph --no-pager --color always | bat'
alias hexyl='hexyl --no-squeezing --character-table ascii'
alias history='history -t "%F %T"'
alias less='less --RAW-CONTROL-CHARS'
alias ll="eza ${EZA_COMMON_DISPLAY} ${EZA_COMMON_FILTERING} ${EZA_COMMON_LONG} --long --all"
alias ls="eza ${EZA_COMMON_DISPLAY} ${EZA_COMMON_FILTERING}"
alias lt="eza ${EZA_COMMON_DISPLAY} ${EZA_COMMON_LONG} --long --all --tree"
alias ping='ping -t 88' # People seeing my pings won't be able to guess my OS
alias pubip='curl icanhazip.com'
alias sshnk='ssh -o "UserKnownHostsFile=/dev/null" -o "StrictHostKeyChecking=no"'
alias tree="eza ${EZA_COMMON_DISPLAY} --tree"
alias vi='nvim'
alias vim='nvim'
alias yt-dlp='yt-dlp --format "bestvideo[height<=1080]+bestaudio/best[height<=1080]" --write-subs --sub-format srt --sub-langs en,nl'

mkcd() {
    mkdir -p "${1}" && cd "${1}"
}

up() {
    local count=${1:-1}
    local up_path=""

    local i
    for ((i = 0; i < count; i++))
    do
        up_path="../${up_path}"
    done

    cd "${up_path}"
}
alias ..='up'

extract() {
    case $1 in
        *.tar.gz|*.tgz) tar -xzf "$1";;
        *.tar.bz2|*.tbz2) tar -xjf "$1";;
        *.zip) unzip "$1";;
        *.rar) unrar x "$1";;
        *) echo "Unknown archive format";;
    esac
}

# Suffix aliases

IMAGE_VIEWER="gwenview"
PDF_VIEWER="okular"
VIDEO_PLAYER="vlc"

alias -s gif="${IMAGE_VIEWER}"
alias -s jpg="${IMAGE_VIEWER}"
alias -s md="${EDITOR}"
alias -s mkv="${VIDEO_PLAYER}"
alias -s mp3="${VIDEO_PLAYER}"
alias -s mp4="${VIDEO_PLAYER}"
alias -s pdf="${PDF_VIEWER}"
alias -s png="${IMAGE_VIEWER}"
alias -s txt="${EDITOR}"
alias -s webp="${IMAGE_VIEWER}"

# Global aliases
# Tip: keep these uppercase to avoid conflicts.

alias -g NO='>/dev/null'
alias -g NE='2>/dev/null'
alias -g NOE='>/dev/null 2>&1'

# ZSH plugins ##################################################################

zsh_fzf_tab_file="/etc/profiles/per-user/${USER}/share/fzf-tab/fzf-tab.plugin.zsh"
if [ -e "${zsh_fzf_tab_file}" ]
then
    source "${zsh_fzf_tab_file}"

    # Disable sort when completing `git checkout`
    zstyle ':completion:*:git-checkout:*' sort false

    # Set list-colors to enable filename colorizing
    if [ -n "${LS_COLORS}" ]
    then
        zstyle ':completion:*' list-colors ${(s.:.)LS_COLORS}
    fi

    # Disable grouping
    zstyle ':completion:*' group-name 'single'
    zstyle ':completion:*' format ''

    # No prefixes prepending the list entries
    zstyle ':fzf-tab:*' prefix ''

    # Force zsh not to show completion menu, which allows fzf-tab to capture the unambiguous prefix
    zstyle ':completion:*' menu no

    # Use fzf default options
    # NOTE: This may lead to unexpected behavior since some flags break this plugin.
    # See https://github.com/Aloxaf/fzf-tab/issues/455.
    zstyle ':fzf-tab:*' use-fzf-default-opts yes
else
    echo "WARNING: fzf-tab integration not found!"
fi

ZSH_HIGHLIGHT_HIGHLIGHTERS=(main regexp)

# https://github.com/zsh-users/zsh-syntax-highlighting/blob/master/docs/highlighters/main.md
typeset -A ZSH_HIGHLIGHT_STYLES
ZSH_HIGHLIGHT_STYLES[arg0]="fg=${CONSTANT_NUMERIC}"
ZSH_HIGHLIGHT_STYLES[back-dollar-quoted-argument]="fg=${ESCAPED_CHAR}"
ZSH_HIGHLIGHT_STYLES[back-double-quoted-argument]="fg=${ESCAPED_CHAR}"
ZSH_HIGHLIGHT_STYLES[command-substitution-delimiter]="fg=${CONTROL_FLOW}"
ZSH_HIGHLIGHT_STYLES[comment]="fg=${COMMENT}"
ZSH_HIGHLIGHT_STYLES[dollar-double-quoted-argument]="fg=${KEYWORD_OR_VARIABLE}"
ZSH_HIGHLIGHT_STYLES[double-quoted-argument]="fg=${STRING}"
ZSH_HIGHLIGHT_STYLES[globbing]="fg=${KEYWORD_OR_VARIABLE}"
ZSH_HIGHLIGHT_STYLES[path]="fg=${KEYWORD_OR_VARIABLE}"
ZSH_HIGHLIGHT_STYLES[path_prefix]="fg=${KEYWORD_OR_VARIABLE}"
ZSH_HIGHLIGHT_STYLES[process-substitution-delimiter]="fg=${CONTROL_FLOW}"
ZSH_HIGHLIGHT_STYLES[reserved-word]="fg=${CONTROL_FLOW}"
ZSH_HIGHLIGHT_STYLES[single-quoted-argument]="fg=${STRING}"
ZSH_HIGHLIGHT_STYLES[unknown-token]="fg=${ERROR}"

# https://github.com/zsh-users/zsh-syntax-highlighting/blob/master/docs/highlighters/regexp.md

typeset -A ZSH_HIGHLIGHT_REGEXP
ZSH_HIGHLIGHT_REGEXP+=('\$([[:alnum:]_]+|\{[[:alnum:]_]+\})' "fg=${KEYWORD_OR_VARIABLE}") # Unquoted dollar variables (e.g. `$foo`, `${foo}` not in double quotes)

