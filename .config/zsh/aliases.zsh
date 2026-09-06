#!/usr/bin/env zsh

alias ..='up'
alias clean='~/.nixos/scripts/clean.sh'
alias colors='~/.config/zsh/color-test.sh'
alias dd='dd status=progress'
alias df="dysk --units binary --all --filter 'disk<>\"\" & mount_point<>/nix/store' --bar-width 20 --cols mount_point+size+used+free+use+type+disk+filesystem --sort mount_point"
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
