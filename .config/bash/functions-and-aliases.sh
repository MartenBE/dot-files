#!/usr/bin/env bash

# "For almost every purpose, shell functions are preferable to aliases."
# ~ https://www.gnu.org/software/bash/manual/html_node/Aliases.html

# Use `command` and `builtin` to prevent recursion when a function has the same name as a command.

# NixOS's `/etc/bashrc` defines these aliases. Aliases take priority over functions, so we need to remove them.
unalias l ll ls 2>/dev/null

# TODO:
#
#   environment.shellAliases = {
#     l = null;
#     ll = null;
#     ls = null;
#   };
#

# https://github.com/eza-community/eza?tab=readme-ov-file#display-options
EZA_COMMON_DISPLAY=(--hyperlink --icons)
# https://github.com/eza-community/eza?tab=readme-ov-file#filtering-options
EZA_COMMON_FILTERING=(--group-directories-first)
# https://github.com/eza-community/eza?tab=readme-ov-file#long-view-options
EZA_COMMON_LONG=(--binary --extended --git --git-repos --group --header --links --time-style "+%a %_d %b %Y %R")

function ..() {
    up "${@}"
}

function cat() {
    bat "${@}"
}

function cd() {
    z "${@}"
}

function clean() {
    ~/.nixos/scripts/clean.sh
}

function colors() {
    ~/.config/bash/color-test.sh
}

function csv() {
    ov --quit-if-one-screen --view-mode csv "${1}"
}

function dd() {
    command dd status=progress "${@}"
}

function df() {
    dysk --units binary --bar-width 18 --cols mount_point+size+used+free+use+type+disk+filesystem --sort mount_point
}

function dig() {
    local name="${1}"
    shift

    if [[ -z "${name}" ]]; then
        echo "Usage: dig <name> [dig options]"
        return 1
    fi

    local output
    local type

    local records=""
    local servers=""

    for type in "A" "AAAA"; do
        output=$(command dig +noall +answer +identify "${@}" -q "${name}" -t "${type}")

        records+=$(grep --invert-match '^;;' <<<"${output}")$'\n'
        servers+=$(sed --quiet "s/^;; Received .* from /${type} records from /p" <<<"${output}")$'\n'
    done

    if [[ -z "${records//$'\n'/}" ]]; then
        echo "No records found for ${name}"
    else
        column --table \
            --table-columns NAME,TTL,CLASS,TYPE,DATA \
            --table-columns-limit 5 \
            --output-separator '    ' \
            <<<"${records}"
    fi

    echo

    column --table \
        --table-columns-limit 2 \
        --output-separator ' ' \
        <<<"${servers}"
}

function du() {
    dua
}

function gitd() {
    git diff | delta
}

function gitds() {
    git diff | delta --side-by-side
}

function gitg() {
    git-graph --color always | bat
}

function gits() {
    git status
}

function hexyl() {
    command hexyl --no-squeezing --character-table ascii "${@}" | ov --quit-if-one-screen --view-mode "general${OV_VIEW_MODE_SUFFIX}"
}

function hex_to_xterm() {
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

function json() {
    jaq --indent 4 . "${1}" | bat --language json --file-name "${1}"
}

function keys() {

    command cat <<"EOF"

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

function less() {
    command less --RAW-CONTROL-CHARS "${@}"
}

function ll {
    eza "${EZA_COMMON_DISPLAY[@]}" "${EZA_COMMON_FILTERING[@]}" "${EZA_COMMON_LONG[@]}" --long --all "${@}"
}

function ls {
    eza "${EZA_COMMON_DISPLAY[@]}" "${EZA_COMMON_FILTERING[@]}" "${@}"
}

function lt {
    eza "${EZA_COMMON_DISPLAY[@]}" "${EZA_COMMON_LONG[@]}" --long --all --tree "${@}"
}

function md() {
    # TODO: https://github.com/charmbracelet/glow/pull/1023 .
    local style_file
    if [ "${TERMINAL_COLOR_THEME}" = "light" ]; then
        style_file="${HOME}/.config/glow/light.json"
    else
        style_file="${HOME}/.config/glow/dark.json"
    fi

    # 20 is the width of the sidebar in ov.
    local width=$(((100 - 20) * $(tput cols) / 100))

    glow -s "${style_file}" -w "${width}" "${@}" | ov --view-mode "glow${OV_VIEW_MODE_SUFFIX}" --sidebar-mode sections
}

function mkcd() {
    # shellcheck disable=SC2164
    mkdir -p "${1}" && builtin cd "${1}" # `builtin` to prevent expansion from zoxide.
}

# People seeing my pings won't be able to guess my OS.
function ping() {
    command ping -t 88 "${@}"
}

pubip() {
    local ip
    local none="/"

    ip=$(curl --silent --fail --max-time 5 https://ipv4.icanhazip.com)
    if [ -z "${ip}" ]; then
        ip="${none}"
    fi
    echo "IPv4: ${ip}"

    ip=$(curl --silent --fail --max-time 5 https://ipv6.icanhazip.com)
    if [ -z "${ip}" ]; then
        ip="${none}"
    fi
    echo "IPv6: ${ip}"
}

function up() {
    local count=${1:-1}
    local up_path=""

    local i
    for ((i = 0; i < count; i++)); do
        up_path="../${up_path}"
    done

    # shellcheck disable=SC2164
    builtin cd "${up_path}"
}

function rebuild() {
    (
        builtin cd ~/.nixos &&
            nix flake update &&
            sudo nixos-rebuild switch --flake "${HOME}/.nixos#$(hostname)"
    )
}

function sshnk() {
    ssh -o "UserKnownHostsFile=/dev/null" -o "StrictHostKeyChecking=no" "${@}"
}

function tree {
    eza "${EZA_COMMON_DISPLAY[@]}" --tree "${@}"
}

function update() {
    ~/.nixos/scripts/update.sh
}

function vi() {
    nvim "${@}"
}

function vim() {
    nvim "${@}"
}

function yaml() {
    jaq --indent 4 --to yaml . "${1}" | bat --language yaml --file-name "${1}"
}
