# Which VS Code color goes where

Tools don't have VS Code's concepts, so every part of a tool has to be matched to the VS Code
color with the same *role*. This file lists those matches. Look the values up with
`scripts/vscode_colors.py` (never from this file or from memory: they change between VS Code
releases). Values that need blending are marked *(alpha)*: use `--blend --onto <surface>`.

Contents
1. Terminal emulators (and anything that only has 16 ANSI colors)
2. Window chrome: status bars, tab bars, prompts, multiplexers
3. Popups, menus, pickers, fuzzy finders
4. Text editing: cursor line, selection, search, line numbers, whitespace
5. Diagnostics and messages
6. Git and diffs
7. Syntax highlighting (bat, delta, editors, pagers)
8. Per-tool notes

---

## 1. Terminal emulators

`vscode_colors.py terminal` prints everything below for both themes.

| Terminal part | VS Code key | Note |
|---|---|---|
| ANSI 0–15 | `terminal.ansiBlack` … `terminal.ansiBrightWhite` | Built-in defaults; no Modern theme overrides them. Use all 16 as is, also in light (`ansiWhite` is #555555 there: it's meant as text on white). |
| Background | `editor.background` (or `terminal.background`) | See "Which background" below. |
| Foreground | `terminal.foreground` | Modern sets it (#CCCCCC / #3B3B3B). |
| Cursor | `terminalCursor.foreground`, else `terminal.foreground` | VS Code's terminal falls back to its *text* color, not to `editorCursor.foreground` (`getXtermTheme()` in xtermTerminal.ts). Light Modern sets a blue terminal cursor; Dark Modern sets none, so the dark cursor is the text color. |
| Cursor text | `terminalCursor.background`, else the background | |
| Selection background | `terminal.selectionBackground` | Falls back to `editor.selectionBackground`. |
| Selection text | keep the cell's own color if the tool allows it (`CellForeground`, `none`), else the foreground | VS Code doesn't recolor selected text. |
| Pane split / border | `terminal.border` | |
| Search match / current match | `terminal.findMatchHighlightBackground` *(alpha)* / `terminal.findMatchBackground` | |
| Scrollbar thumb | `scrollbarSlider.background` *(alpha)* | |
| URL / hyperlink | `textLink.foreground` | |

**Which background.** VS Code's integrated terminal sits in the panel, so it uses
`panel.background` (#181818 / #F8F8F8). A standalone terminal usually hosts a VS Code-themed
editor (Neovim with vscode.nvim, …); using `editor.background` (#1F1F1F / #FFFFFF) then avoids a
visible band around the editor. Default to `editor.background` and mention the alternative; if
the user says the terminal should look like VS Code's terminal panel, use `panel.background`.

**Tools that only have 16 colors and no separate background/foreground** (Linux console
`\e]P0…`, some status bars): color 0 doubles as the background and color 7 as the text color.
Put `editor.background` in 0 and `terminal.foreground` in 7 there, the other 14 as above.

**Dark/light pairs**: always produce both themes unless the user asks for one, and keep the
tool's existing way of switching (two files, a palette name, an auto-switch script, …).

## 2. Window chrome: status bars, tab bars, prompts, multiplexers

Modern's chrome is flat: the status bar, tab strip and side bar share one dark/light gray, and
blue (`statusBarItem.remoteBackground`, the "accent") marks what is active. vscode.nvim's lualine
theme uses this scheme, so tools using it line up with Neovim.

| Part | VS Code key | Modern values for orientation |
|---|---|---|
| Bar background (outermost, "section c") | `statusBar.background` | #181818 / #F8F8F8 |
| Bar text | `statusBar.foreground` | |
| Inner segment ("section b") | `statusBar.border` | #2B2B2B / #E5E5E5 |
| Active/main segment ("section a", mode) | bg `statusBarItem.remoteBackground`, fg `statusBarItem.remoteForeground` | blue, white text |
| Dimmed / inactive text | `tab.inactiveForeground` (or `descriptionForeground`) | |
| Tab bar background | `editorGroupHeader.tabsBackground` | |
| Active tab | bg `tab.activeBackground`, fg `tab.activeForeground`, top border `tab.activeBorderTop` | |
| Inactive tab | bg `tab.inactiveBackground`, fg `tab.inactiveForeground` | |
| Hovered tab / item | `tab.hoverBackground` / `list.hoverBackground` | |
| Window border, splits | `editorGroup.border` *(alpha)* or `panel.border` | |

Powerline-style tab bars and prompts often look better with the status bar scheme (accent for
the active tab, `statusBar.border` for the rest) than with VS Code's real tab colors, which are
nearly the same gray as the bar. Pick one, keep it consistent with the user's other tools
(look at their statusline/prompt), and say which you picked.

Prompt segments for errors: bg `diffEditor.removedLineBackground` *(alpha)*, text `editor.foreground`;
warnings in `editorWarning.foreground`; dim info (durations, hints) in `descriptionForeground` /
`tab.inactiveForeground`.

## 3. Popups, menus, pickers, fuzzy finders

| Part | VS Code key |
|---|---|
| Menu / completion background | `editorSuggestWidget.background` (= `editorWidget.background`) |
| Menu text | `editorSuggestWidget.foreground` |
| Selected item | bg `editorSuggestWidget.selectedBackground`, fg `editorSuggestWidget.selectedForeground` (follow `quickInputList.focus*`) |
| Matched characters | `editorSuggestWidget.highlightForeground` / `list.highlightForeground` |
| Matched characters in the selected item | `editorSuggestWidget.focusHighlightForeground` / `quickInputList.focusHighlightForeground` |
| Picker / prompt window | bg `quickInput.background`, fg `quickInput.foreground` |
| Borders of floating windows | `editorWidget.border` *(alpha, blend onto the widget background)* |
| Hover/info popups | `editorHoverWidget.background`, `editorHoverWidget.border` |
| Scrollbar | `scrollbarSlider.background` *(alpha)* |
| Item kinds (function, class, variable icons) | `symbolIcon.functionForeground`, `symbolIcon.classForeground`, `symbolIcon.variableForeground`, … |
| Prompt / pointer / marker in fzf-like tools | the accent `statusBarItem.remoteBackground` or `focusBorder` |
| Info / header text | `descriptionForeground` |

## 4. Text editing

| Part | VS Code key |
|---|---|
| Text, background | `editor.foreground`, `editor.background` |
| Cursor | `editorCursor.foreground` |
| Current line | `editor.lineHighlightBorder` (VS Code draws a border; use it as background) |
| Line numbers / current | `editorLineNumber.foreground` / `editorLineNumber.activeForeground` |
| Selection / unfocused selection | `editor.selectionBackground` / `editor.inactiveSelectionBackground` |
| Search matches / current match | `editor.findMatchHighlightBackground` *(alpha)* / `editor.findMatchBackground` |
| Same word elsewhere (read / write) | `editor.wordHighlightBackground` / `editor.wordHighlightStrongBackground` *(alpha)* |
| Matching bracket | `editorBracketMatch.background` *(alpha)* + `editorBracketMatch.border` |
| Rainbow brackets | `editorBracketHighlight.foreground1..3` (VS Code cycles through 3) |
| Indent guides / active guide | `editorIndentGuide.background1` / `editorIndentGuide.activeBackground1` |
| Whitespace markers | `editorWhitespace.foreground` *(alpha)* |
| Ruler / color column | `editorRuler.foreground` |
| Folded text | `editor.foldBackground` *(alpha)* |
| Inlay hints | `editorInlayHint.foreground`, `editorInlayHint.background` *(alpha)* |
| Ghost text (AI/completion previews) | `editorGhostText.foreground` *(alpha)* |
| Code lens | `editorCodeLens.foreground` |
| Unnecessary/unused code | `editorUnnecessaryCode.opacity`: VS Code fades the text; approximate by blending `editor.foreground` with that alpha onto the background |

## 5. Diagnostics and messages

| Part | VS Code key |
|---|---|
| Error / warning / info text and underline | `editorError.foreground` / `editorWarning.foreground` / `editorInfo.foreground` |
| Hint | `editorHint.foreground` *(alpha)*, drawn as dotted underline |
| Error messages in UI | `errorForeground` |
| Links | `textLink.foreground` |
| Debugger current line | `editor.stackFrameHighlightBackground` *(alpha)* |

## 6. Git and diffs

| Part | VS Code key |
|---|---|
| Gutter / sign column: added, modified, deleted | `editorGutter.addedBackground`, `editorGutter.modifiedBackground`, `editorGutter.deletedBackground` |
| File names in trees/status: added, modified, deleted, untracked, ignored, conflict | `gitDecoration.addedResourceForeground`, `…modifiedResourceForeground`, `…deletedResourceForeground`, `…untrackedResourceForeground`, `…ignoredResourceForeground`, `…conflictingResourceForeground` |
| Diff line backgrounds (added / removed) | `diffEditor.insertedLineBackground` / `diffEditor.removedLineBackground` *(alpha)* |
| Changed characters within a line | `diffEditor.insertedTextBackground` / `diffEditor.removedTextBackground` *(alpha; blend onto the line background, not the editor background)* |
| `+`/`-` text in diff output (no backgrounds) | syntax scopes `markup.inserted`, `markup.deleted`, `markup.changed`, `meta.diff.header` |

VS Code has no "changed line" color: it shows the old line red and the new line green. Tools with
one "changed" color (Vim's `DiffChange`) can only approximate this; use the inserted colors and say so.

## 7. Syntax highlighting

Syntax colors come from the theme's `tokenColors` (TextMate scopes) and, with language servers,
semantic tokens. Resolve them, don't guess:

```bash
vscode_colors.py get --scope string.regexp --scope "source.css entity.name.tag"
vscode_colors.py get --semantic macro --semantic variable.readonly
```

`--scope` colors a scope stack the way VS Code colors a token (most specific rule wins), so it also
answers language-specific questions (JSON keys, CSS selectors, HTML attributes differ in Light+).
Give the whole stack the grammar produces, outermost scope first and space separated: a scope
without a rule of its own has the color of the scopes around it. Bash command names, for example,
are `source.shell entity.name.function.call.shell entity.name.command.shell`, which is
`entity.name.function`'s color; `entity.name.command.shell` alone would wrongly come out as plain
text. For a tool that uses its own token names (Pygments, Chroma, Tree-sitter captures, Vim groups),
map each of its tokens to the TextMate scope VS Code's grammars give that kind of text, then
resolve that scope. Common ones:

| Kind of text | Scope to resolve |
|---|---|
| Comment | `comment` |
| String / regex / escape | `string`, `string.regexp`, `constant.character.escape` |
| Number | `constant.numeric` |
| true/false/null | `constant.language` |
| Keyword (`if`, `return` vs `function`, `const`) | `keyword.control` (pink/purple) vs `keyword`, `storage.type` (blue) |
| Operator | `keyword.operator` |
| Function name | `entity.name.function` |
| Type, class, namespace | `entity.name.type`, `entity.name.class`, `entity.name.namespace` |
| Primitive type (`int`) | `support.type.primitive` (teal in TS/Python), `storage.type.built-in` (blue in C) |
| Variable / parameter / property | `variable`, `variable.parameter`, `variable.other.property` |
| Constant / enum member | `variable.other.constant`, `variable.other.enummember` |
| HTML/XML tag, attribute, `<>` | `entity.name.tag`, `entity.other.attribute-name`, `punctuation.definition.tag` |
| Markdown heading, bold, italic, code, link | `markup.heading`, `markup.bold`, `markup.italic`, `markup.inline.raw`, `markup.underline.link` |
| Diff added/removed | `markup.inserted`, `markup.deleted` |

Text no rule colors uses `editor.foreground` (Modern: #CCCCCC / #3B3B3B, while operators are
#D4D4D4 / #000000 — keep that difference).

## 8. Per-tool notes

- **Neovim**: the user may use vscode.nvim (github.com/Mofiqul/vscode.nvim or a local clone).
  Change colors in that colorscheme, not in scattered `nvim_set_hl` overrides. In personal config
  that adds groups, read colors from highlight groups (`nvim_get_hl(0, {name = 'Normal'})`) instead
  of palette key names, which change between versions. A plugin manager may load a *copy* of a
  local clone (vim.pack, lazy's `dir` vs `url`): check what's actually on the runtimepath.
- **WezTerm**: per-window `set_config_overrides` keeps old colors in open windows; when they
  compare only one field (e.g. the background) to decide whether to refresh, a changed tab bar
  color with an unchanged background never arrives. Compare the whole color table.
- **Starship**: palettes (`[palettes.name]`) are often switched by a script
  (`starship config palette …`); edit both palettes and leave `palette = …` alone.
- **tmux**: `status-style`, `window-status-current-style`, `pane-border-style`,
  `pane-active-border-style`, `message-style`, `mode-style` (copy-mode selection).
- **fzf**: `--color=fg,bg,hl,fg+,bg+,hl+,info,prompt,pointer,marker,spinner,header,border,label,query`
  (section 3).
- **bat / delta**: they take a `.tmTheme` (TextMate) file; build it from the token rules (section 7)
  plus `editor.*` for background, caret, selection, line highlight. delta also has
  `plus-style`/`minus-style` (section 6).
- **lazygit, btop, k9s, yazi, …**: their YAML/TOML themes are UI chrome: map with sections 2–6.
- **GTK/Qt apps, i3/sway, zathura, …**: only when the user names them (GUI apps and the desktop are
  out of scope otherwise, see SKILL.md). Same idea: background/foreground from section 4, selection
  and focus from section 3, accents from section 2.
