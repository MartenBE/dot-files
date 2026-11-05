#!/usr/bin/env bash

keys() {
    cat <<"EOF"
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
    mkdir -p "${1}" && cd "./${1}" # `./` to prevent expansion from zoxide.
}

up() {
    local count=${1:-1}
    local up_path=""

    local i
    for ((i = 0; i < count; i++)); do
        up_path="../${up_path}"
    done

    cd "${up_path}"
}

csv() {
    ov --quit-if-one-screen --view-mode csv "${1}"
}

json() {
    jaq --indent 4 . "${1}" | bat --language json --file-name "${1}"
}

yaml() {
    jaq --indent 4 --to yaml . "${1}" | bat --language yaml --file-name "${1}"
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
    local hex="${1}"

    # Remove leading #
    hex="${hex#\#}"

    # Validate length
    if [[ "${#hex}" -ne "6" ]]; then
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

dig_short() {
    local name="${1}"
    shift

    local output
    local type

    local records=""
    local servers=""

    for type in "A" "AAAA"; do
        # `command` bypasses the dig alias, so this doesn't call itself recursively.
        output=$(command dig +noall +answer +identify "${@}" -q "${name}" -t "${type}")

        records+=$(grep --invert-match '^;;' <<< "${output}")$'\n'
        servers+=$(sed --quiet "s/^;; Received .* from /${type} records from /p" <<< "${output}")$'\n'
    done

    if [[ -z "${records//$'\n'/}" ]]; then
        echo "No records found for ${name}"
    else
        column --table \
            --table-columns NAME,TTL,CLASS,TYPE,DATA \
            --table-columns-limit 5 \
            --output-separator '    ' \
            <<< "${records}"
    fi

    echo

    column --table \
        --table-columns-limit 2 \
        --output-separator ' ' \
        <<< "${servers}"
}

# Some aliases use the above functions, so declare them after the functions
#
alias ..='up'
alias cat='bat'
alias clean='~/.nixos/scripts/clean.sh'
alias colors='~/.config/zsh/color-test.sh'
alias dd='dd status=progress'
alias df='dysk --units binary --bar-width 18 --cols mount_point+size+used+free+use+type+disk+filesystem --sort mount_point'
alias dig="dig_short"
alias du='dua'
alias gitd='git diff | delta'
alias gitds='git diff | delta --side-by-side'
alias gitg='git-graph --color always | bat'
alias gits='git status'
alias help='~/.config/zsh/help.zsh'
alias hexyl='hexyl --no-squeezing --character-table ascii'
alias less='less --RAW-CONTROL-CHARS'
alias ping='ping -t 88' # People seeing my pings won't be able to guess my OS
alias pubip='curl icanhazip.com'
alias rebuild='(cd ~/.nixos && nix flake update && sudo nixos-rebuild switch --flake "${HOME}/.nixos#$(hostname)")'
alias sshnk='ssh -o "UserKnownHostsFile=/dev/null" -o "StrictHostKeyChecking=no"'
alias update='~/.nixos/scripts/update.sh'
alias vi='nvim'
alias vim='nvim'
alias yt-dlp='yt-dlp --format "bestvideo[height<=1080]+bestaudio/best[height<=1080]" --write-subs --sub-format srt --sub-langs en,nl'