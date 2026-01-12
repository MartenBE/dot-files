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

NIXOS_DIR="${HOME}/.nixos"
DOTFILES_DIR="${HOME}/.dotfiles"

header "testing sudo"

# When using fingerprints, it isn't always obvious if the check hangs on sudo or
# the fingerprint reader. By checking sudo now, we now what is the culprit.
sudo echo "Sudo works."

header "nixos files repo"

cd "${NIXOS_DIR}" || exit 1
git pull

header "dot files repo"

cd "${DOTFILES_DIR}" || exit 1
git pull
stow --dir "${DOTFILES_DIR}" --target "${HOME}" --verbose .

header "nix"

sudo nix-channel --update

cd "${NIXOS_DIR}" || exit 1
nix flake update
sudo nixos-rebuild switch --flake "${NIXOS_DIR}#$(hostname)"

header "neovim"

if command -v nvim &>/dev/null; then
	nvim --headless -c "Lazy! sync" -c "qa" |
		grep --fixed-strings 'Finished task checkout' |
		sort
	echo "Updated plugins."
	echo
	nvim --headless -c "TSUpdate" -c "qa"
	echo # Newline necessary
	echo "Updated treesitter language parsers."
else
	echo "Neovim is not installed."
fi

header "tldr"

if command -v tldr &>/dev/null; then
	tldr --update
else
	echo "Tldr is not installed."
fi

header "podman"

if command -v podman &>/dev/null; then
	podman auto-update
else
	echo "Podman is not installed."
fi

echo "Done ..."
