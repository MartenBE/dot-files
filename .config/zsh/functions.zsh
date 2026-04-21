#!/usr/bin/env zsh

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

extract() {
    case $1 in
        *.tar.gz|*.tgz) tar -xzf "$1";;
        *.tar.bz2|*.tbz2) tar -xjf "$1";;
        *.zip) unzip "$1";;
        *.rar) unrar x "$1";;
        *) echo "Unknown archive format";;
    esac
}