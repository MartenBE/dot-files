#!/usr/bin/env zsh

alias ..='up'
alias clean='~/.nixos/scripts/clean.sh'
alias dd='dd status=progress'
alias df='duf --hide special --hide-mp /nix/store'
alias disks='ls -l /dev/disk/by-id'
alias du='dua'
alias gitd='git diff | delta'
alias gitds='git diff | delta --side-by-side'
alias gitg='git-graph --no-pager --color always | bat'
alias gits='git status'
alias help='~/.config/zsh/help.zsh'
alias hexyl='hexyl --no-squeezing --character-table ascii'
alias history='history -t "%F %T"'
alias less='less --RAW-CONTROL-CHARS'
alias ping='ping -t 88' # People seeing my pings won't be able to guess my OS
alias pubip='curl icanhazip.com'
alias rebuild='(cd ~/.nixos && nix flake update && sudo nixos-rebuild switch --flake "${HOME}/.nixos#$(hostname)")'
alias sshnk='ssh -o "UserKnownHostsFile=/dev/null" -o "StrictHostKeyChecking=no"'
alias update='~/.nixos/scripts/update.sh'
alias vi='nvim'
alias vim='nvim'
alias yt-dlp='yt-dlp --format "bestvideo[height<=1080]+bestaudio/best[height<=1080]" --write-subs --sub-format srt --sub-langs en,nl'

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
