---
name: vscode-modern
description: Make the colors of a CLI tool, terminal emulator, shell prompt, multiplexer, TUI, pager or editor theme match VS Code's latest Dark Modern and Light Modern themes (syntax colors from Dark+/Light+), using the current theme files and built-in color defaults from VS Code's GitHub repository. Use this whenever the user wants kitty, wezterm, alacritty, ghostty, foot, Windows Terminal, tmux, zellij, starship, fzf, bat, delta, lazygit, btop, lualine, a Neovim/Vim colorscheme or any other tool to look like VS Code, to use "vscode colors", "Dark Modern", "Light Modern", "Dark+" or "Light+", or to be updated to VS Code's newest colors — even if they only say something like "make my terminal look like vscode" or "sync X with my vscode theme".
---

# Match a tool to VS Code Dark Modern / Light Modern

The goal is that the tool looks like it belongs to VS Code: the same backgrounds, text, accent,
selection, git and syntax colors, in both the dark and the light variant, taken from VS Code's
*current* sources instead of from memory.

**Scope: terminal tools only.** This skill is for what runs in or makes up the terminal: terminal
emulators, shells and prompts, multiplexers, pagers, TUIs, CLI programs and terminal editors. When
the user asks broadly ("my CLI tools", "everything in my dotfiles"), leave GUI applications
(screenshot tools, password managers, image editors, …) and the desktop environment (panel,
compositor, desktop or GTK/Qt themes) alone, even when their config sits next to the others and
contains colors; at most mention them as left out. Change such an app only when the user names it.

## 1. Get the real colors

**Target: the latest Dark Modern / Light Modern on VS Code's `main` branch.** That is what this
skill is for, so use `main` even when the VS Code installed on the machine is older and shows
slightly different colors; the user can update VS Code, and they asked for the current themes.
Use another version only when the user asks for one (`--ref 1.147.0`, a tag or a commit). If you
notice the installed VS Code differs from `main` in a way the user will see (Light Modern's quick
open selection went from gray to blue after 1.147, for example), mention it in the summary
instead of silently switching targets.

VS Code's colors change between releases, so look every value up with the bundled script instead
of trusting memory, older themes or the installed VS Code:

```bash
python3 <skill-dir>/scripts/vscode_colors.py terminal                       # what a terminal emulator needs, both themes
python3 <skill-dir>/scripts/vscode_colors.py get --key statusBar.background --key editorWidget.border --blend
python3 <skill-dir>/scripts/vscode_colors.py get --scope string.regexp --semantic macro
python3 <skill-dir>/scripts/vscode_colors.py dump --theme light            # every key, as JSON
```

It downloads `dark_modern.json` / `light_modern.json` from github.com/microsoft/vscode (branch
`main`; `--ref` for another branch, tag or commit), follows their `include` chain
(Modern → Plus → VS), and evaluates VS Code's built-in defaults from the TypeScript sources for
every key a theme doesn't set — terminal ANSI colors, selection, git colors, diff colors and more
only exist there. Downloads are cached for a day. Without network it falls back to a bundled
snapshot and says so in its first output line; tell the user when that happens.

Every output starts with the commit it used (`github.com/microsoft/vscode @ 169f56d…`): mention
it in your summary so the user knows which VS Code version the tool now matches.

**Transparent colors.** Many VS Code colors have an alpha channel (`#RRGGBBAA`). Few tools can
draw transparency, so blend them onto the surface they appear on (`--blend --onto '#202020'`,
or `vscode_colors.py blend <color> <background>`). Blend onto the real surface: a popup border
onto the popup background, a changed-characters highlight onto the diff line background.

**Keys reported as NOT FOUND** are registered in a VS Code source file the script doesn't fetch.
Don't invent a value: say so, use the closest key that does resolve, or add the file to
`REGISTRY_FILES` in the script (search the vscode repo for `registerColor('<key>'`).

## 2. Understand the tool's current setup

Before editing, read the tool's config and find out:

- **Where the colors live**: a separate theme file, a palette section, inline in the main config,
  generated from another file. Edit the place that is the source of truth.
- **How dark/light switching works**: two theme files, two palettes and a switch command, an
  auto-switch script reacting to the OS appearance, a runtime hook. Keep that mechanism and
  update both variants unless the user asks for only one.
- **Anything that caches colors at runtime**: per-window overrides, a statusline theme loaded
  once, generated files. Make sure the new colors actually reach running instances (see the
  per-tool notes in the role map).
- **What else is themed alongside it**: a statusline in Neovim, a prompt, a multiplexer. Matching
  those (same accent, same segment colors) matters more to the user than any single tool being
  "pure".

## 3. Map each part of the tool to a VS Code color

Read `references/role-map.md`. It lists, per kind of tool part, which VS Code key to use:
terminal ANSI colors and backgrounds, status bars/tabs/prompts, popups and fuzzy finders,
editing surfaces, diagnostics, git and diffs, syntax (TextMate scopes), plus tool-specific
pitfalls (Neovim, WezTerm, Starship, tmux, fzf, bat/delta, …).

The short version:

- **Terminal emulators**: the 16 `terminal.ansi*` defaults; background `editor.background`
  (so an editor inside blends in; `panel.background` if they want VS Code's terminal panel look);
  foreground `terminal.foreground`; cursor `terminalCursor.foreground`, else the terminal text color
  (that's VS Code's own fallback, not the editor cursor); selection `terminal.selectionBackground`.
  `vscode_colors.py terminal` already follows these fallbacks.
- **Status bars, tab bars, prompts**: `statusBar.background` for the bar, `statusBar.border`
  for inner segments, the accent `statusBarItem.remoteBackground` with
  `statusBarItem.remoteForeground` for the active segment/tab/mode.
- **Menus and pickers**: `editorSuggestWidget.*` / `quickInput*` / `list.highlightForeground`.
- **Git**: `editorGutter.*Background` for signs, `gitDecoration.*` for file names, `diffEditor.*` for
  diff backgrounds.
- **Syntax**: resolve TextMate scopes with `--scope`; don't map by eye.

When a part has no VS Code counterpart (a tool-specific accent, a "warning" level VS Code doesn't
have), choose the nearest role and mention the choice in the summary.

## 4. Edit, keeping the user's file intact

- Keep the file's structure, ordering, comments and value style (hex case, quotes, `#` or not).
  Add a short comment naming the VS Code key when it helps the next person (`# statusBar.background`).
- Replace hard-coded colors that were *derived* from the old theme too, not only the obvious
  palette block.
- If other config reads this tool's color names (e.g. a script referencing palette keys), check
  it still works after a rename; prefer not renaming.

## 5. Check the result

- Parse what you wrote (TOML/JSON/YAML/Lua) and, where the tool offers it, let it load the config
  (`wezterm --config-file … show-keys`, `starship prompt`, `tmux source-file`, `kitty +runpy`,
  `nvim --headless`, `bat --list-themes` after `bat cache --build`, …).
- Compare a few rendered or resolved values against the script's output (e.g. the escape codes in
  `starship prompt`, or `nvim_get_hl` in Neovim) for both themes.
- Say what you couldn't verify (a GUI you can't see, a reload you can't trigger).

## 6. Report

Finish with a short summary for the user:

- which files changed and which VS Code commit/date the colors come from;
- a compact table of the main parts → VS Code key → dark / light value;
- the choices you made (background, tab style, parts without a VS Code counterpart);
- visible differences from before (e.g. "light `white` is now gray #555555, as in VS Code");
- approximations (blended transparency, effects the tool can't draw) and anything unverified;
- how to see it (reload command, new window, next prompt).
