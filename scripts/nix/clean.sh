#!/usr/bin/env bash

set -e

echo
echo "=== nix-collect-garbage ==="
echo

sudo nix-collect-garbage --delete-old
nix-collect-garbage --delete-old

echo
echo "=== nix-store --optimise ==="
echo

sudo nix-store --optimise
nix-store --optimise

echo
echo "=== Storage used in nix store ==="
echo

sudo du -s -h /nix/store

echo
echo "Done ..."
