#!/usr/bin/env bash

set -e

header() {
	local text="$1"
	local prefix="=== "
	local suffix=" "
	local total_width=80

	local prefix_len=${#prefix}
	local suffix_len=${#suffix}
	local text_len=${#text}

	local fill_len=$((total_width - prefix_len - text_len - suffix_len))

	echo
	if ((fill_len < 0)); then
		echo "${prefix}${text}" # fallback: too long
	else
		printf "%s%s%s%s\n" "$prefix" "$text" "$suffix" "$(printf '=%.0s' $(seq 1 $fill_len))"
	fi
	echo
}

header "nixos files repo"

cd "${HOME}/.nixos" || exit 1
git pull

header "dot files repo"

cd "${HOME}/.dotfiles" || exit 1
git pull
stow --dir "${HOME}/.dotfiles" --target "${HOME}" --verbose .

header "nix"

sudo nixos-rebuild test --flake "${HOME}/.nixos#$(hostname)"

header "neovim"

if command -v nvim &>/dev/null; then
	nvim --headless "+Lazy! sync" +qa |
		grep --fixed-strings 'Finished task checkout' |
		sort
	echo "Updated plugins"
	echo
	nvim --headless -c "TSUpdateSync" -c 'qa'
	echo # Newline necessary
	echo "Updated treesitter language parsers"
else
	echo "Neovim is not installed"
fi

header "tldr"

if command -v tldr &>/dev/null; then
	tldr --update
else
	echo "Tldr is not installed"
fi

header "podman"

if command -v podman &>/dev/null; then
	podman auto-update
else
	echo "Podman is not installed"
fi

echo "Done ..."
