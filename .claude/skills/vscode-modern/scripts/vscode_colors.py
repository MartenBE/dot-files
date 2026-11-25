#!/usr/bin/env python3
"""Exact colors of VS Code's default themes (Dark Modern / Light Modern by default), from VS Code's
GitHub repository (microsoft/vscode, branch `main` unless --ref is given).

A theme file only lists what it changes: dark_modern.json includes dark_plus.json, which includes
dark_vs.json, and every key a theme doesn't set falls back to VS Code's built-in default (defined
with registerColor() in the TypeScript sources). Terminal ANSI colors, selection, git colors, ...
are such defaults. This script fetches both and resolves a key the way VS Code does.

Fetched files are cached for a day in ~/.cache/vscode-modern/. Without network it uses the cache,
or else the snapshot bundled in ../references/vscode-snapshot.json (it says so in its output).

Examples:
  vscode_colors.py info
  vscode_colors.py get --key editor.background --key terminal.ansiRed
  vscode_colors.py get --theme light --key editor.findMatchHighlightBackground --blend
  vscode_colors.py get --scope string.regexp --scope "source.css entity.name.tag"
  vscode_colors.py get --semantic macro --semantic variable.readonly
  vscode_colors.py terminal            # the colors a terminal emulator needs, both themes
  vscode_colors.py dump --theme dark   # every resolved key as JSON
  vscode_colors.py blend '#EA5C0055' '#1F1F1F'
  vscode_colors.py snapshot            # refresh the bundled offline snapshot

Colors with an alpha channel (#RRGGBBAA) are printed as is; `--blend` adds the color pre-blended
onto the editor background (or onto --onto), because most tools can't draw transparent colors.
"""

import argparse
import colorsys
import json
import os
import re
import sys
import time
import urllib.error
import urllib.request

HERE = os.path.dirname(os.path.abspath(__file__))
SNAPSHOT = os.path.normpath(os.path.join(HERE, '..', 'references', 'vscode-snapshot.json'))
CACHE = os.path.join(os.environ.get('XDG_CACHE_HOME', os.path.expanduser('~/.cache')), 'vscode-modern')
CACHE_SECONDS = 24 * 3600
REPO = 'microsoft/vscode'

VARIANTS = {
    'modern': ('dark_modern.json', 'light_modern.json'),
    'plus': ('dark_plus.json', 'light_plus.json'),
    'vs': ('dark_vs.json', 'light_vs.json'),
}
THEME_DIR = 'extensions/theme-defaults/themes/'
THEME_FILES = sorted({f for pair in VARIANTS.values() for f in pair})

# Files with registerColor() calls that matter outside VS Code itself. The files in
# src/vs/platform/theme/common/colors/ are listed through the GitHub API (this list is the fallback).
COLOR_DIR = 'src/vs/platform/theme/common/colors'
COLOR_DIR_FALLBACK = ['baseColors.ts', 'chartsColors.ts', 'editorColors.ts', 'inputColors.ts', 'listColors.ts',
                      'menuColors.ts', 'minimapColors.ts', 'miscColors.ts', 'quickpickColors.ts', 'searchColors.ts']
REGISTRY_FILES = [
    'src/vs/editor/common/core/editorColorRegistry.ts',  # line numbers, cursor, brackets, rulers, ...
    'src/vs/workbench/common/theme.ts',  # tabs, status bar, panels, side bar, title bar, ...
    'src/vs/workbench/contrib/terminal/common/terminalColorRegistry.ts',  # terminal + ANSI colors
    'src/vs/workbench/contrib/scm/common/quickDiff.ts',  # editorGutter.added/modified/deleted
    'src/vs/editor/contrib/symbolIcons/browser/symbolIcons.ts',  # symbolIcon.* (completion kinds)
    'src/vs/editor/contrib/suggest/browser/suggestWidget.ts',  # editorSuggestWidget.*
    'src/vs/editor/contrib/folding/browser/foldingDecorations.ts',  # editor.foldBackground
    'src/vs/editor/contrib/wordHighlighter/browser/highlightDecorations.ts',  # editor.wordHighlight*
    'src/vs/editor/contrib/peekView/browser/peekView.ts',  # peekView*
    'src/vs/workbench/contrib/debug/browser/callStackEditorContribution.ts',  # editor.stackFrameHighlightBackground
]
# Many more colors are registered elsewhere in src/vs/**/contrib; a key from such a file comes back as
# "not found". Add its file here (search the repo for registerColor('<key>') to find it).
EXTENSION_FILES = ['extensions/git/package.json']  # gitDecoration.*
SEMANTIC_FILE = 'src/vs/platform/theme/common/tokenClassificationRegistry.ts'

NAMED = {'white': '#FFFFFF', 'black': '#000000', 'transparent': '#00000000', 'blue': '#0000FF',
         'red': '#FF0000', 'green': '#00FF00', 'cyan': '#00FFFF', 'lightgrey': '#D3D3D3'}
FUNCTIONS = {'transparent', 'darken', 'lighten', 'oneOf', 'opaque', 'ifDefinedThenElse', 'lessProminent',
             'withOpacity', 'mix'}


# ------------------------------------------------------------------------------------------------
# Fetching


def http_get(url):
    request = urllib.request.Request(url, headers={'User-Agent': 'vscode-modern-colors'})
    with urllib.request.urlopen(request, timeout=30) as response:
        return response.read().decode('utf-8')


def cached(name, fetch, refresh):
    """Returns fetch() and caches it under `name`; reuses a cache younger than a day."""
    path = os.path.join(CACHE, name.replace('/', '__'))
    fresh = os.path.exists(path) and time.time() - os.path.getmtime(path) < CACHE_SECONDS
    if fresh and not refresh:
        with open(path, encoding='utf-8') as f:
            return f.read()
    try:
        text = fetch()
    except (urllib.error.URLError, OSError) as error:
        if os.path.exists(path):  # stale cache is better than nothing
            print('warning: %s; using cached %s' % (error, name), file=sys.stderr)
            with open(path, encoding='utf-8') as f:
                return f.read()
        raise
    os.makedirs(CACHE, exist_ok=True)
    with open(path, 'w', encoding='utf-8') as f:
        f.write(text)
    return text


def fetch_sources(ref, refresh):
    """Downloads everything needed from GitHub, pinned to one commit so the files belong together."""
    def commit():
        data = json.loads(http_get('https://api.github.com/repos/%s/commits/%s' % (REPO, ref)))
        return json.dumps({'sha': data['sha'], 'date': data['commit']['committer']['date']})
    info = json.loads(cached('commit-%s.json' % ref, commit, refresh))
    sha = info['sha']

    def raw(path):
        return cached('%s/%s' % (sha[:12], path),
                      lambda: http_get('https://raw.githubusercontent.com/%s/%s/%s' % (REPO, sha, path)), refresh)

    def listing():
        data = json.loads(http_get('https://api.github.com/repos/%s/contents/%s?ref=%s' % (REPO, COLOR_DIR, sha)))
        return json.dumps([f['name'] for f in data if f['name'].endswith('.ts')])
    try:
        color_dir = json.loads(cached('%s/colors-listing.json' % sha[:12], listing, refresh))
    except (urllib.error.URLError, OSError, ValueError, KeyError):
        color_dir = COLOR_DIR_FALLBACK

    sources = {'ref': ref, 'sha': sha, 'date': info['date'], 'themes': {}, 'registry': {}, 'extensions': {}}
    for name in THEME_FILES:
        sources['themes'][name] = raw(THEME_DIR + name)
    for path in [COLOR_DIR + '/' + n for n in color_dir] + REGISTRY_FILES + [SEMANTIC_FILE]:
        try:
            sources['registry'][path] = raw(path)
        except urllib.error.HTTPError as error:  # a file moved upstream: skip it, keep going
            print('warning: %s: %s' % (path, error), file=sys.stderr)
    for path in EXTENSION_FILES:
        sources['extensions'][path] = raw(path)
    return sources


# ------------------------------------------------------------------------------------------------
# Parsing


def strip_comments(text, trailing_commas=False):
    """Removes // and /* */ comments outside strings (JSONC theme files and TypeScript)."""
    out, i, n, quote = [], 0, len(text), None
    while i < n:
        ch = text[i]
        if quote:
            out.append(ch)
            if ch == '\\':
                out.append(text[i + 1])
                i += 1
            elif ch == quote:
                quote = None
        elif ch in '"\'`':
            quote = ch
            out.append(ch)
        elif text.startswith('//', i):
            while i < n and text[i] != '\n':
                i += 1
            continue
        elif text.startswith('/*', i):
            i = text.index('*/', i) + 2
            continue
        else:
            out.append(ch)
        i += 1
    result = ''.join(out)
    return re.sub(r',(\s*[}\]])', r'\1', result) if trailing_commas else result


def split_top_level(text, sep=','):
    parts, depth, cur, quote = [], 0, [], None
    for ch in text:
        if quote:
            cur.append(ch)
            if ch == quote:
                quote = None
            continue
        if ch in '"\'`':
            quote = ch
        elif ch in '([{':
            depth += 1
        elif ch in ')]}':
            depth -= 1
        if ch == sep and depth == 0:
            parts.append(''.join(cur).strip())
            cur = []
        else:
            cur.append(ch)
    last = ''.join(cur).strip()
    if last:
        parts.append(last)
    return parts


def call_args(text, open_paren):
    """The text between the parenthesis at `open_paren` and its matching close."""
    depth, quote = 0, None
    for i in range(open_paren, len(text)):
        ch = text[i]
        if quote:
            if ch == '\\':
                continue
            if ch == quote:
                quote = None
        elif ch in '"\'`':
            quote = ch
        elif ch == '(':
            depth += 1
        elif ch == ')':
            depth -= 1
            if depth == 0:
                return text[open_paren + 1:i]
    return ''


def object_fields(text):
    """`{ dark: x, light: y }` -> {'dark': 'x', 'light': 'y'}; None if `text` isn't an object literal."""
    text = text.strip()
    if not (text.startswith('{') and text.endswith('}')):
        return None
    fields = {}
    for part in split_top_level(text[1:-1]):
        m = re.match(r"""['"]?([\w$.-]+)['"]?\s*:\s*(.*)""", part, re.S)
        if m:
            fields[m.group(1)] = m.group(2).strip()
    return fields


def half_up(x):
    """Rounds .5 up like browsers do (Python's round() rounds .5 to even)."""
    return int(x + 0.5)


def norm_hex(h):
    h = h.strip().lstrip('#')
    if len(h) in (3, 4):
        h = ''.join(c * 2 for c in h)
    if len(h) == 8 and h[6:].lower() == 'ff':
        h = h[:6]
    return '#' + h.upper()


def rgba(color):
    h = norm_hex(color).lstrip('#')
    r, g, b = (int(h[i:i + 2], 16) for i in (0, 2, 4))
    return r, g, b, (int(h[6:8], 16) / 255 if len(h) == 8 else 1.0)


def to_hex(r, g, b, a=1.0):
    return norm_hex('%02X%02X%02X%02X' % (half_up(r), half_up(g), half_up(b), half_up(a * 255)))


def with_alpha(color, factor):
    r, g, b, a = rgba(color)
    return to_hex(r, g, b, a * factor)


def parse_value(expr, ctx):
    """A color expression from the TypeScript sources -> '#hex', a number, {'ref': key},
    {'op': name, 'args': [...]} or {'expr': text} when it isn't understood."""
    e = ' '.join(expr.split())
    if e in ('null', 'undefined', ''):
        return None
    if re.fullmatch(r'-?(\d+\.?\d*|\.\d+)', e):
        return float(e)
    m = re.fullmatch(r"""['"](#[0-9A-Fa-f]{3,8})['"]""", e)
    if m:
        return norm_hex(m.group(1))
    m = re.fullmatch(r"""['"]([a-zA-Z][\w-]*(?:\.[\w-]+)*)['"]""", e)
    if m:
        return {'ref': m.group(1)}
    m = re.fullmatch(r"""Color\.fromHex\(\s*['"](#[0-9A-Fa-f]{3,8})['"]\s*\)(?:\.transparent\(\s*([\d.]+)\s*\))?""", e)
    if m:
        return with_alpha(m.group(1), float(m.group(2))) if m.group(2) else norm_hex(m.group(1))
    m = re.fullmatch(r'Color\.(\w+)(?:\.transparent\(\s*([\d.]+)\s*\))?', e)
    if m and m.group(1) in NAMED:
        return with_alpha(NAMED[m.group(1)], float(m.group(2))) if m.group(2) else NAMED[m.group(1)]
    m = re.fullmatch(r'new Color\(\s*new RGBA\(\s*(\d+)\s*,\s*(\d+)\s*,\s*(\d+)\s*(?:,\s*([\d.]+)\s*)?\)\s*\)', e)
    if m:
        return to_hex(int(m.group(1)), int(m.group(2)), int(m.group(3)), float(m.group(4) or 1))
    if re.fullmatch(r'[A-Za-z_$][\w$]*', e):
        if e in ctx['vars']:
            return {'ref': ctx['vars'][e]}
        if e in ctx['consts']:
            return ctx['consts'][e]
    m = re.fullmatch(r'([A-Za-z_$][\w$]*)\((.*)\)', e, re.S)
    if m and m.group(1) in FUNCTIONS:
        return {'op': m.group(1), 'args': [parse_value(a, ctx) for a in split_top_level(m.group(2))]}
    return {'expr': e}


def parse_registry(files):
    """All registerColor() defaults, terminal ANSI defaults and the semantic token -> scope mapping."""
    texts = {path: strip_comments(text) for path, text in files.items()}
    ctx = {'vars': {}, 'consts': {}}
    for text in texts.values():
        for m in re.finditer(r"""(?:const|let)\s+([A-Za-z_$][\w$]*)\s*=\s*registerColor\(\s*['"]([^'"]+)['"]""", text):
            ctx['vars'][m.group(1)] = m.group(2)
    for text in texts.values():
        for m in re.finditer(r'(?:const|let)\s+([A-Za-z_$][\w$]*)\s*=\s*((?:new Color\(new RGBA\([^)]*\)\))|Color\.fromHex\([^)]*\))', text):
            value = parse_value(m.group(2), {'vars': {}, 'consts': {}})
            if isinstance(value, str):
                ctx['consts'][m.group(1)] = value
    # Constants holding a color operation, e.g.
    # `const fooDefault = ifDefinedThenElse(editorSuggestWidgetSelectedBackground, a, b)`.
    # Two passes, so a constant may use another one defined later in another file.
    for _ in range(2):
        for text in texts.values():
            for m in re.finditer(r'(?:const|let)\s+([A-Za-z_$][\w$]*)\s*=\s*(%s)\(' % '|'.join(sorted(FUNCTIONS)), text):
                expr = m.group(2) + '(' + call_args(text, m.end() - 1) + ')'
                value = parse_value(expr, ctx)
                if isinstance(value, dict) and 'op' in value:
                    ctx['consts'][m.group(1)] = value

    defaults = {}
    for text in texts.values():
        for m in re.finditer(r'\bregisterColor\(', text):
            args = split_top_level(call_args(text, m.end() - 1))
            if len(args) < 2:
                continue
            key = re.fullmatch(r"""['"]([^'"]+)['"]""", args[0])
            if not key:
                continue
            fields = object_fields(args[1])
            if fields is not None and ('dark' in fields or 'light' in fields):
                defaults[key.group(1)] = {side: parse_value(fields.get(side, 'null'), ctx) for side in ('dark', 'light')}
            else:
                value = parse_value(args[1], ctx)
                defaults[key.group(1)] = {'dark': value, 'light': value}
        # Terminal ANSI colors: 'terminal.ansiRed': { index: 1, defaults: { light: '#cd3131', dark: ... } }
        for m in re.finditer(r"""['"](terminal\.ansi\w+)['"]\s*:\s*\{\s*index\s*:\s*\d+\s*,\s*defaults\s*:\s*(\{[^{}]*\})""", text):
            fields = object_fields(m.group(2))
            defaults[m.group(1)] = {side: parse_value(fields.get(side, 'null'), ctx) for side in ('dark', 'light')}

    semantic_map = {}
    semantic_text = next((t for p, t in texts.items() if p.endswith('tokenClassificationRegistry.ts')), '')
    for m in re.finditer(r"""(?:registerTokenType|registerTokenStyleDefault)\(\s*['"]([\w.]+)['"][^;]*?\[\[\s*((?:['"][^'"]+['"]\s*,?\s*)+)\]""", semantic_text):
        semantic_map.setdefault(m.group(1), re.findall(r"""['"]([^'"]+)['"]""", m.group(2)))
    return defaults, semantic_map


def parse_extension_colors(files):
    defaults = {}
    for text in files.values():
        for c in json.loads(text).get('contributes', {}).get('colors', []):
            d = c.get('defaults', {})
            defaults[c['id']] = {side: (norm_hex(d[side]) if str(d.get(side, '')).startswith('#')
                                        else ({'ref': d[side]} if isinstance(d.get(side), str) else None))
                                 for side in ('dark', 'light')}
    return defaults


def parse_theme(name, theme_texts):
    """A theme with its `include` chain: colors, token rules (base first), semantic colors."""
    data = json.loads(strip_comments(theme_texts[name], trailing_commas=True))
    colors, rules, semantic = {}, [], {}
    if data.get('include'):
        base = parse_theme(os.path.basename(data['include']), theme_texts)
        colors.update(base['colors'])
        rules.extend(base['tokenColors'])
        semantic.update(base['semanticTokenColors'])
    colors.update({k: v for k, v in (data.get('colors') or {}).items()})
    for rule in data.get('tokenColors') or []:
        scopes = rule.get('scope') or []
        if isinstance(scopes, str):
            scopes = [s.strip() for s in scopes.split(',')]
        rules.append({'scope': [s for s in scopes if s], 'settings': rule.get('settings', {})})
    semantic.update(data.get('semanticTokenColors') or {})
    return {'name': data.get('name'), 'colors': colors, 'tokenColors': rules, 'semanticTokenColors': semantic}


def build(sources):
    registry, semantic_map = parse_registry(sources['registry'])
    registry.update(parse_extension_colors(sources['extensions']))
    return {
        'origin': 'github.com/%s @ %s (%s, %s)' % (REPO, sources['sha'][:12], sources['ref'], sources['date'][:10]),
        'sha': sources['sha'], 'date': sources['date'],
        'semanticMap': semantic_map,
        'defaults': {side: {k: v[side] for k, v in registry.items()} for side in ('dark', 'light')},
        'themes': {name: parse_theme(name, sources['themes']) for name in THEME_FILES},
    }


def load(ref, refresh, offline):
    if not offline:
        try:
            return build(fetch_sources(ref, refresh))
        except (urllib.error.URLError, OSError, ValueError, KeyError) as error:
            print('warning: could not fetch from GitHub (%s)' % error, file=sys.stderr)
    if os.path.exists(SNAPSHOT):
        with open(SNAPSHOT, encoding='utf-8') as f:
            data = json.load(f)
        data['origin'] = 'OFFLINE SNAPSHOT ' + data['origin'] + ' (may be outdated)'
        return data
    sys.exit('No network and no snapshot at %s' % SNAPSHOT)


# ------------------------------------------------------------------------------------------------
# Resolving


def theme_view(data, variant, side):
    theme = data['themes'][VARIANTS[variant][0 if side == 'dark' else 1]]
    return dict(theme, defaults=data['defaults'][side])


def resolve_key(theme, key, seen=frozenset()):
    """A key's effective color: the theme's own value, else the built-in default (evaluated)."""
    if key in seen:
        return {'expr': 'circular reference to ' + key}
    if key in theme['colors']:
        value = theme['colors'][key]
        return norm_hex(value) if isinstance(value, str) and value.startswith('#') else value
    return evaluate(theme, theme['defaults'].get(key), seen | {key})


def hsl_adjust(color, factor, lighten):
    """VS Code's Color.darken/lighten scale the HSL lightness by (1 -/+ factor)."""
    r, g, b, a = rgba(color)
    h, l, s = colorsys.rgb_to_hls(r / 255, g / 255, b / 255)
    l = min(1.0, l + l * factor) if lighten else max(0.0, l - l * factor)
    r, g, b = colorsys.hls_to_rgb(h, l, s)
    return to_hex(r * 255, g * 255, b * 255, a)


def blend(color, onto):
    """Draws `color` (maybe with alpha) onto an opaque background, like a browser would."""
    r, g, b, a = rgba(color)
    br, bg, bb, _ = rgba(onto)
    return to_hex(br + (r - br) * a, bg + (g - bg) * a, bb + (b - bb) * a)


def evaluate(theme, value, seen):
    if value is None or isinstance(value, (str, float)):
        return value
    if 'ref' in value:
        return resolve_key(theme, value['ref'], seen)
    if 'op' not in value:
        return value
    op, raw = value['op'], value['args']
    if op == 'ifDefinedThenElse':  # VS Code checks whether the *theme* sets the key
        key = raw[0]['ref'] if isinstance(raw[0], dict) and 'ref' in raw[0] else None
        return evaluate(theme, raw[1] if key in theme['colors'] else raw[2], seen)
    args = [evaluate(theme, a, seen) for a in raw]
    if op == 'oneOf':
        return next((a for a in args if isinstance(a, str)), None)
    if not args or args[0] is None:
        return None
    if not isinstance(args[0], str):
        return {'expr': '%s(%s)' % (op, json.dumps(args))}
    number = len(args) > 1 and isinstance(args[1], float)
    if op == 'transparent' and number:
        return with_alpha(args[0], args[1])
    if op == 'withOpacity' and number:
        r, g, b, _ = rgba(args[0])
        return to_hex(r, g, b, args[1])
    if op in ('darken', 'lighten') and number:
        return hsl_adjust(args[0], args[1], op == 'lighten')
    if op == 'opaque':
        return blend(args[0], args[1]) if len(args) > 1 and isinstance(args[1], str) else args[0]
    return {'expr': '%s(%s)' % (op, json.dumps(args))}


def scope_score(selector, stack):
    """Score of a TextMate selector against a scope stack (innermost last); None if no match."""
    parts = selector.split()
    if not parts:
        return None

    def prefix(sel, scope):
        return sel.count('.') + 1 if scope == sel or scope.startswith(sel + '.') else None

    last = prefix(parts[-1], stack[-1])
    if last is None:
        return None
    j = len(stack) - 2
    for part in reversed(parts[:-1]):  # ancestors must appear further out, in order
        while j >= 0 and prefix(part, stack[j]) is None:
            j -= 1
        if j < 0:
            return None
        j -= 1
    return (last, len(parts))


def resolve_scope(theme, scope_text):
    """Like VS Code: per setting, the most specific matching rule wins; later rules win ties."""
    stack = scope_text.split()
    best = {}
    for index, rule in enumerate(theme['tokenColors']):
        for selector in rule['scope']:
            score = scope_score(selector, stack)
            if score is None:
                continue
            for setting in ('foreground', 'fontStyle'):
                if setting in rule['settings'] and (setting not in best or (score, index) >= best[setting][0]):
                    best[setting] = ((score, index), rule['settings'][setting], selector)
    if 'foreground' in best:
        result = {'foreground': norm_hex(best['foreground'][1]), 'rule': best['foreground'][2]}
    else:
        result = {'foreground': resolve_key(theme, 'editor.foreground'), 'rule': '(none: editor.foreground)'}
    if 'fontStyle' in best:
        result['fontStyle'] = best['fontStyle'][1]
    return result


def resolve_semantic(data, theme, token):
    if token in theme['semanticTokenColors']:
        v = theme['semanticTokenColors'][token]
        return {'foreground': norm_hex(v if isinstance(v, str) else v['foreground']), 'via': 'semanticTokenColors'}
    scopes = data['semanticMap'].get(token) or data['semanticMap'].get(token.split('.')[0])
    if not scopes:
        return {'foreground': None, 'via': 'no default mapping for ' + token}
    result = resolve_scope(theme, scopes[0])
    return {'foreground': result['foreground'], 'via': 'scope %s, rule %s' % (scopes[0], result['rule'])}


# ------------------------------------------------------------------------------------------------
# CLI

TERMINAL_KEYS = [
    'terminal.background', 'terminal.foreground', 'terminalCursor.foreground', 'terminalCursor.background',
    'terminal.selectionBackground', 'terminal.selectionForeground', 'terminal.inactiveSelectionBackground',
    'terminal.border', 'terminal.findMatchBackground', 'terminal.findMatchHighlightBackground',
] + ['terminal.ansi' + c for c in ('Black', 'Red', 'Green', 'Yellow', 'Blue', 'Magenta', 'Cyan', 'White')] \
  + ['terminal.ansiBright' + c for c in ('Black', 'Red', 'Green', 'Yellow', 'Blue', 'Magenta', 'Cyan', 'White')]

# What a VS Code terminal falls back to at runtime when a terminal.* key has no value
# (getXtermTheme() in src/vs/workbench/contrib/terminal/browser/xterm/xtermTerminal.ts; the
# background depends on where the terminal is shown). Not expressible as registerColor() defaults.
TERMINAL_RUNTIME = {
    'terminal.background': 'panel.background',  # the integrated terminal sits in the panel
    'terminal.foreground': 'editor.foreground',
    'terminalCursor.foreground': 'terminal.foreground',  # xtermTerminal.ts: cursor ?? foreground
    'terminalCursor.background': 'terminal.background',
    'terminal.selectionBackground': 'editor.selectionBackground',
}


def describe(theme, key, value, blend_onto):
    text = json.dumps(value) if isinstance(value, dict) else str(value)
    if key not in theme['colors'] and key not in theme['defaults']:
        return '%-45s NOT FOUND in the theme or the fetched sources (see REGISTRY_FILES in this script)' % key
    notes = []
    if key not in theme['colors'] and value is not None:
        notes.append('built-in default')
    if blend_onto and isinstance(value, str) and len(value) == 9:
        notes.append('blended onto %s: %s' % (blend_onto, blend(value, blend_onto)))
    return '%-45s %s%s' % (key, text, ('   (' + '; '.join(notes) + ')') if notes else '')


def main():
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument('--ref', default='main', help='git branch, tag or commit of microsoft/vscode (default: main)')
    parser.add_argument('--refresh', action='store_true', help='ignore the one-day cache')
    parser.add_argument('--offline', action='store_true', help='use the bundled snapshot')
    sub = parser.add_subparsers(dest='cmd', required=True)

    sub.add_parser('info', help='show where the colors come from')

    g = sub.add_parser('get', help='look up color keys, TextMate scopes or semantic tokens')
    g.add_argument('--variant', choices=sorted(VARIANTS), default='modern')
    g.add_argument('--theme', choices=('dark', 'light', 'both'), default='both')
    g.add_argument('--key', action='append', default=[], help='workbench color key, e.g. editor.background')
    g.add_argument('--scope', action='append', default=[], help='TextMate scope; a stack is space separated')
    g.add_argument('--semantic', action='append', default=[], help='semantic token type[.modifier]')
    g.add_argument('--blend', action='store_true', help='also give alpha colors blended onto --onto')
    g.add_argument('--onto', help='background to blend onto (default: editor.background of the theme)')

    t = sub.add_parser('terminal', help='the colors a terminal emulator theme needs')
    t.add_argument('--variant', choices=sorted(VARIANTS), default='modern')
    t.add_argument('--theme', choices=('dark', 'light', 'both'), default='both')

    d = sub.add_parser('dump', help='every resolved color key of a theme as JSON')
    d.add_argument('--variant', choices=sorted(VARIANTS), default='modern')
    d.add_argument('--theme', choices=('dark', 'light'), default='dark')

    b = sub.add_parser('blend', help='blend a #RRGGBBAA color onto a background')
    b.add_argument('color')
    b.add_argument('onto')

    s = sub.add_parser('snapshot', help='refresh the bundled offline snapshot from GitHub')
    s.add_argument('path', nargs='?', default=SNAPSHOT)

    args = parser.parse_args()

    if args.cmd == 'blend':
        print(blend(args.color, args.onto))
        return

    if args.cmd == 'snapshot':
        data = build(fetch_sources(args.ref, args.refresh))
        with open(args.path, 'w', encoding='utf-8') as f:
            json.dump(data, f, separators=(',', ':'), sort_keys=True)
        print('wrote %s from %s' % (args.path, data['origin']))
        return

    data = load(args.ref, args.refresh, args.offline)

    if args.cmd == 'info':
        print('colors from', data['origin'])
        for name in THEME_FILES:
            theme = data['themes'][name]
            print('  %-18s %-14s %3d colors, %3d token rules' % (name, theme['name'], len(theme['colors']), len(theme['tokenColors'])))
        print('  built-in defaults: %d keys' % len(data['defaults']['dark']))
        return

    if args.cmd == 'dump':
        theme = theme_view(data, args.variant, args.theme)
        keys = sorted(set(theme['defaults']) | set(theme['colors']))
        json.dump({'origin': data['origin'], 'theme': theme['name'],
                   'colors': {k: resolve_key(theme, k) for k in keys}}, sys.stdout, indent=1)
        print()
        return

    sides = ('dark', 'light') if args.theme == 'both' else (args.theme,)
    print('# colors from %s' % data['origin'])
    for side in sides:
        theme = theme_view(data, args.variant, side)
        editor_bg = resolve_key(theme, 'editor.background')
        print('## %s: %s' % (side, theme['name']))
        if args.cmd == 'terminal':
            for key in TERMINAL_KEYS:
                value = resolve_key(theme, key)
                line = describe(theme, key, value, editor_bg)
                chain = []
                while value is None and key in TERMINAL_RUNTIME:  # follow VS Code's runtime fallbacks
                    key = TERMINAL_RUNTIME[key]
                    value = resolve_key(theme, key)
                    chain.append(key)
                if chain:
                    line += '   -> unset; VS Code uses %s = %s' % (' -> '.join(chain), value)
                print(line)
            continue
        onto = args.onto or editor_bg
        for key in args.key:
            print(describe(theme, key, resolve_key(theme, key), onto if args.blend else None))
        for scope in args.scope:
            r = resolve_scope(theme, scope)
            print('%-45s %s%s   (rule: %s)' % ('scope ' + scope, r['foreground'],
                                              ' ' + r['fontStyle'] if r.get('fontStyle') else '', r['rule']))
        for token in args.semantic:
            r = resolve_semantic(data, theme, token)
            print('%-45s %s   (%s)' % ('semantic ' + token, r['foreground'], r['via']))


if __name__ == '__main__':
    main()
