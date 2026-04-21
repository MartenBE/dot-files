#!/usr/bin/env zsh

SECRETS_FILE="${HOME}/secrets.env"
if [ -f "${SECRETS_FILE}" ]
then
    # Keep secrets file private.
    chmod 600 "${SECRETS_FILE}"

    set -o allexport
    source "${SECRETS_FILE}"
    set +o allexport
fi

export EDITOR="nvim"
export MANPAGER="nvim -c 'Man!'"
export XDG_CONFIG_HOME="${HOME}/.config"
export XDG_CACHE_HOME="${HOME}/.cache"

export HISTFILE="${XDG_CACHE_HOME}/.zsh_history"
export HISTSIZE="1000000"
export SAVEHIST="${HISTSIZE}"

# Prefer user-installed binaries over system ones.
export PATH="${HOME}/.local/bin:${HOME}/bin:${PATH}"

# Colors Based on
#   - /usr/share/code/resources/app/extensions/theme-defaults/themes/dark_vs.json
#   - /usr/share/code/resources/app/extensions/theme-defaults/themes/dark_plus.json
#   - /usr/share/code/resources/app/extensions/theme-defaults/themes/dark_modern.json

BLUE="#0000ff"
GREEN="#00ff00"
RED="#ff0000"

BACKGROUND="#1f1f1f"
CLASS_OR_OBJECT_OR_TYPE="#4ec9b0"
COMMENT="#6a9955"
CONSTANT_NUMERIC="#b5cea8"
CONSTANT_OR_ENUM="#4fc1ff"
CONTROL_FLOW="#c586c0"
ERROR="#f85149"
ESCAPED_CHAR="#d7ba7d"
FOREGROUND="#cccccc"
HYPERLINK="#4daafc"
KEYWORD_OR_VARIABLE="#569cd6"
STRING="#ce9178"
SUGGESTION="#888888"