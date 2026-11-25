-- vsc: a small VS Code-like colorscheme (light and dark, follows 'background').
-- Written by hand years ago from screenshots.
vim.cmd('hi clear')
vim.g.colors_name = 'vsc'

local dark = vim.o.background == 'dark'
local p = dark and {
    bg = '#1e1e1e', fg = '#d4d4d4', cursorline = '#282828', linenr = '#858585', linenr_cur = '#c6c6c6',
    visual = '#264f78', search = '#613315', inc = '#515c6a', float = '#252526', border = '#454545',
    pmenu_sel = '#04395e', pmenu_sel_fg = '#ffffff', match = '#18a2fe', status = '#007acc', status_fg = '#ffffff',
    status_nc = '#252526', split = '#444444', nontext = '#3b3b3b',
    error = '#f44747', warn = '#cca700', info = '#3794ff', hint = '#eeeeee',
    comment = '#6a9955', keyword = '#569cd6', control = '#c586c0', string = '#ce9178', regex = '#d16969',
    escape = '#d7ba7d', number = '#b5cea8', func = '#dcdcaa', type = '#4ec9b0', variable = '#9cdcfe',
    constant = '#4fc1ff', operator = '#d4d4d4', tag = '#569cd6', attribute = '#9cdcfe',
} or {
    bg = '#ffffff', fg = '#000000', cursorline = '#eeeeee', linenr = '#237893', linenr_cur = '#0b216f',
    visual = '#add6ff', search = '#f8c9ab', inc = '#a8ac94', float = '#f3f3f3', border = '#c8c8c8',
    pmenu_sel = '#0060c0', pmenu_sel_fg = '#ffffff', match = '#0066bf', status = '#007acc', status_fg = '#ffffff',
    status_nc = '#f3f3f3', split = '#e7e7e7', nontext = '#d3d3d3',
    error = '#e51400', warn = '#bf8803', info = '#1a85ff', hint = '#6c6c6c',
    comment = '#008000', keyword = '#0000ff', control = '#af00db', string = '#a31515', regex = '#811f3f',
    escape = '#ee0000', number = '#098658', func = '#795e26', type = '#267f99', variable = '#001080',
    constant = '#0070c1', operator = '#000000', tag = '#800000', attribute = '#e50000',
}

local hl = function(group, spec) vim.api.nvim_set_hl(0, group, spec) end

-- Editor
hl('Normal', { fg = p.fg, bg = p.bg })
hl('CursorLine', { bg = p.cursorline })
hl('LineNr', { fg = p.linenr })
hl('CursorLineNr', { fg = p.linenr_cur })
hl('Visual', { bg = p.visual })
hl('Search', { bg = p.search })
hl('IncSearch', { bg = p.inc })
hl('NonText', { fg = p.nontext })
hl('WinSeparator', { fg = p.split })
hl('NormalFloat', { fg = p.fg, bg = p.float })
hl('FloatBorder', { fg = p.border, bg = p.float })
hl('Pmenu', { fg = p.fg, bg = p.float })
hl('PmenuSel', { fg = p.pmenu_sel_fg, bg = p.pmenu_sel })
hl('PmenuMatch', { fg = p.match, bold = true })
hl('StatusLine', { fg = p.status_fg, bg = p.status })
hl('StatusLineNC', { fg = p.fg, bg = p.status_nc })

-- Diagnostics
hl('DiagnosticError', { fg = p.error })
hl('DiagnosticWarn', { fg = p.warn })
hl('DiagnosticInfo', { fg = p.info })
hl('DiagnosticHint', { fg = p.hint })

-- Syntax (treesitter)
hl('Comment', { fg = p.comment })
hl('@comment', { link = 'Comment' })
hl('@keyword', { fg = p.keyword })
hl('@keyword.conditional', { fg = p.control })
hl('@keyword.return', { fg = p.control })
hl('@string', { fg = p.string })
hl('@string.regexp', { fg = p.regex })
hl('@string.escape', { fg = p.escape })
hl('@number', { fg = p.number })
hl('@function', { fg = p.func })
hl('@type', { fg = p.type })
hl('@variable', { fg = p.variable })
hl('@constant', { fg = p.constant })
hl('@operator', { fg = p.operator })
hl('@tag', { fg = p.tag })
hl('@tag.attribute', { fg = p.attribute })
