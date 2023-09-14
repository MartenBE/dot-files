#!/usr/bin/env bash

echo "=== DNF =================================================================="
sudo dnf upgrade --refresh -y
echo

echo "=== Flatpak =============================================================="
if command -v flatpak &> /dev/null
then
    flatpak update -y
    flatpak remove --unused -y
else
    echo "Flatpak is not installed"
fi
echo

# echo "=== Pip =================================================================="
# if command -v pip3 &> /dev/null
# then
#     if ! command -v pipupgrade &> /dev/null
#     then
#         sudo pip3 install pipupgrade
#     fi
#
#     sudo pipupgrade
# else
#     echo "Pip is not installed"
# fi
# echo

echo "=== Neovim ==============================================================="
if command -v nvim &> /dev/null
then
    nvim --headless "+Lazy! sync" +qa
else
    echo "Neovim is not installed"
fi
echo

echo "Done ..."

