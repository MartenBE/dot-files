#!/usr/bin/env bash

CONFIG="$HOME/.config/cosmic/com.system76.CosmicTheme.Mode/v1/is_dark"

if [ "$(cat "${CONFIG}")" = "true" ]; then
    echo -n false >"${CONFIG}"
else
    echo -n true >"${CONFIG}"
fi
