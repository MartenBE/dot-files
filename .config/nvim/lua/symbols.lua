-- https://unicodeplus.com/search
-- https://unicode.party/
-- https://www.nerdfonts.com/cheat-sheet
-- https://github.com/ryanoasis/nerd-fonts/wiki/Glyph-Sets-and-Code-Points
-- Use `ga` to get the unicode codepoint of a character

POWERLINE_SYMBOLS = {
    divider_left_full = "", -- nf-pl-left_hard_divider
    divider_left_half = "", -- nf-pl-left_soft_divider
    divider_right_full = "", -- nf-pl-right_hard_divider
    divider_right_half = "", -- nf-pl-right_soft_divider
    git_branch = "", -- nf-pl-git_branch
}

FILE_SYMBOLS = {
    alternate_file = "⮂",
    modified = "●",
    folder = "", -- nf-fa-folder
    folder_open = "", -- nf-fa-folder_open
    folder_empty = "", -- nf-fa-folder_o
    readonly = "󰌾", -- nf-md-lock, unicode alternative: 🔒(U+1F512) or 🚫 (U+1F6AB) or ⛔ (U+26D4)
}

OS_SYMBOLS = {
    linux = "", -- nf-dev-linux
    windows = "", -- nf-dev-windows
    mac = "", -- nf-dev-apple
}

DIAGNOSTIC_SYMBOLS = {
    error = "󰅙", -- nf-md-close_circle, unicode alternative: ❌(U+274C)
    warning = "", -- nf-fa-warning, unicode alternative: ⚠️(U+26A0)
    info = "", -- nf-fa-info_circle, unicode alternative: ℹ️(U+2139)
    hint = "󰌵", -- nf-md-lightbulb, unicode alternative: 💡(U+1F4A1)
}

LSP_SYMBOLS = {
    label = "LSP",
    action = "", -- nf-oct-light_bulb
    code_lens = "", -- nf-fa-search
    indicator_frames = { "|", "/", "-", "\\" },
    -- indicator_frames = { ".  ", ".. ", "..." },
    -- indicator_frames = { "◜", "◝", "◞", "◟" },
    -- indicator_frames = { '⠋', '⠙', '⠹', '⠸', '⠼','⠴', '⠦', '⠧', '⠇', '⠏' },
    -- indicator_frames = { "🌘", "🌗","🌖","🌕","🌔", "🌓", "🌒", "🌑", },
    done = "✓",
}

LUALINE_SYMBOLS = {
    searchcount = "", -- nf-fa-search
    selectioncount = "󰦨", -- nf-md-text
}

TREESITTER_SYMBOLS = {
    label = "TS",
}

FORMATTER_SYMBOLS = {
    label = "F",
}

LINTER_SYMBOLS = {
    label = "L",
}

GIT_SYMBOLS = {
    added = "+",
    modified = "~",
    deleted = "-",
    renamed = "➝",
    untracked = "?",
    ignored = "󰈉", -- nf-md-eye_off
    unstaged = "", -- nf-fa-square_o
    staged = "", -- nf-fa-plus_square_o
    conflict = "", -- nf-dev-git_pull_request
}

CHEVRONS = {
    up = "", -- nf-fa-chevron_up
    right = "", -- nf-fa-chevron_right
    down = "", -- nf-fa-chevron_down
    left = "", -- nf-fa-chevron_left
}

LINES = {
    vertical = "│",
}

CHARS = {
    diff = "╱",
    tab = "» ",
    space = "•",
    eol = "↲",
    nbsp = "␣",
    extends = CHEVRONS.right,
    precedes = CHEVRONS.left,
    showbreak = "↪",
}
