# README

## Installation

```console
cd ~
git clone git@gitlab.com:MartenBE/dot-files.git .dotfiles
cd .dotfiles
stow --dir "${HOME}/.dotfiles" --target "${HOME}" --verbose .
stow --dir "${HOME}/.dotfiles" --target "${HOME}" --verbose kde
```

Two packages: `.` is everything, `kde/` is the Plasma config. The repo root
ignores `kde/` via `.stow-local-ignore`, so it has to be stowed by name.

## Plasma

KDE writes its config through the stow symlinks, so changing something in System
Settings shows up directly as a `git diff` here.

KConfig looks these files up by fixed name directly under `$XDG_CONFIG_HOME`, so
they cannot be nested in a subdirectory of `~/.config`. Keeping them in the
`kde/` stow package is a repo-side split only: the symlinks it plants still land
flat in `~/.config`, they just point at `kde/.config/` instead of `.config/`.

Tracked, because it is portable between machines and distros:

| File                  | What                                |
| --------------------- | ----------------------------------- |
| `kdeglobals`          | Colours, fonts, colour scheme       |
| `kdedefaults/`        | Look-and-feel: Breeze Dark, cursors |
| `kglobalshortcutsrc`  | All global shortcuts                |
| `kwinrulesrc`         | Window rules                        |
| `dolphinrc`           | Dolphin settings                    |
| `spectaclerc`         | Spectacle settings                  |
| `kservicemenurc`      | Context menu entries                |
| `kscreenlockerrc`     | Lock screen timeout                 |
| `kactivitymanagerdrc` | Activities                          |
| `kded5rc`/`kded6rc`   | kded module autoloading             |
| `baloofilerc`         | Baloo exclude filters               |
| `plasma-localerc`     | Locale formats                      |
