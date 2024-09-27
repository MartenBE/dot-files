#!/usr/bin/env bash

echo "=== DNF =================================================================="
dnf_excludes="--exclude=kernel* --exclude=zfs*"
echo "Excludes: ${dnf_excludes}"
sudo dnf upgrade --refresh ${dnf_excludes} --assumeyes
echo

echo "=== Flatpak =============================================================="
if command -v flatpak &> /dev/null
then
    flatpak update --assumeyes
    flatpak remove --unused --assumeyes
else
    echo "Flatpak is not installed"
fi
echo

echo "=== Python ==============================================================="
if command -v uv &> /dev/null
then
    uv tool upgrade --all
    echo
else
    echo "Uv is not installed"
fi
echo

echo "=== Node.js =============================================================="
if command -v npm &> /dev/null
then
    sudo npm upgrade --global
    echo
else
    echo "Npm is not installed"
fi
echo

echo "=== Neovim ==============================================================="
if command -v nvim &> /dev/null
then
    nvim --headless "+Lazy! sync" +qa 1>/dev/null
    echo "Updated plugins"
    echo
else
    echo "Neovim is not installed"
fi
echo

echo "=== Tldr ================================================================="
if command -v tldr &> /dev/null
then
    tldr --update
else
    echo "Tldr is not installed"
fi
echo

echo "Done ..."

