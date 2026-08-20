#!/usr/bin/env bash

set -u

readonly SAMPLE='gYw' # test text shown inside each cell
readonly RESET=$'\033[0m'

# ---------------------------------------------------------------------------
# The 16 palette colours, as two rows of eight (normal, then bright).
# ---------------------------------------------------------------------------

print_palette() {
    local row start colour

    for row in 0 1; do
        start=$((row * 8))
        for ((colour = start; colour < start + 8; colour++)); do
            printf '  \033[38;5;%dm███ %2d%s' "${colour}" "${colour}" "${RESET}"
        done
        echo
    done
}

# ---------------------------------------------------------------------------
# Foreground codes down the side: default, bold, then 30-37 plain and bold.
# ---------------------------------------------------------------------------

foreground_codes() {
    local colour

    printf '%s\n' '' '1'
    for colour in {30..37}; do
        printf '%s\n' "${colour}" "1;${colour}"
    done
}

print_header() {
    local background
    local -r names=(black red green yellow blue magenta cyan white)

    printf '%12s  ' 'def'
    for background in {40..47}; do
        printf '%10s' "${background}m"
    done
    echo

    printf '%14s' ' '
    for name in "${names[@]}"; do
        printf '%10s' "${name}"
    done
    echo
}

print_table() {
    local foreground background

    print_header

    while IFS= read -r foreground; do
        # Row label, e.g. "1;31m" — right-aligned so the codes line up.
        printf ' %5s ' "${foreground}m"

        # First column: this foreground on the default background.
        printf '\033[%sm  %s  %s' "${foreground}" "${SAMPLE}" "${RESET}"

        # Then the same foreground over each background in turn.
        for background in {40..47}; do
            printf ' \033[%sm\033[%dm   %s   %s' \
                "${foreground}" "${background}" "${SAMPLE}" "${RESET}"
        done
        echo
    done < <(foreground_codes)
}

main() {
    echo
    print_palette
    echo
    print_table
}

main "$@"
