#!/usr/bin/env zsh

bin="ghost-complete"

command -v "${bin}" >/dev/null 2>&1 || {
    echo "Error: ${bin} is not installed" >&2
}

bin_path="$(realpath "$(command -v ${bin})")"
package_path="$(dirname "$(dirname "${bin_path}")")"

source "${package_path}/share/ghost-complete/shell/init.zsh"
source "${package_path}/share/ghost-complete/shell/ghost-complete.zsh"