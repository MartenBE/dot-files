#!/usr/bin/env zsh

keys() {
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
}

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

hash_folder() {
    local input_folder="$1"
    local hash_command="${2:-sha256sum}"

    echo "Hashing folder: \"${input_folder}\" using \"${hash_command}\""

    (
        # Cd to the input folder to ensure the relative paths outputted by find
        # are consistent and not affected by the current working directory.
        cd "${input_folder}"
        find . -type f -exec "${hash_command}" {} \; | sort | "${hash_command}"
    )
}

hex_to_xterm() {
    local hex="$1"

    # Remove leading #
    hex="${hex#\#}"

    # Validate length
    if [[ "${#hex}" -ne "6" ]]
    then
      echo "Invalid hex color: ${1}"
      return 1
    fi

    # Extract RGB components
    local r="${hex:0:2}"
    local g="${hex:2:2}"
    local b="${hex:4:2}"

    # Convert to decimal
    printf "%d;%d;%d" "0x$r" "0x$g" "0x$b"
}
