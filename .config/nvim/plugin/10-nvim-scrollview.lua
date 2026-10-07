vim.pack.add({ "https://github.com/dstein64/nvim-scrollview" })

require("scrollview").setup({
    include_end_region = true, -- https://github.com/dstein64/nvim-scrollview/issues/58
    signs_scrollbar_overlap = "over",

    signs_on_startup = {
        -- "changelist",   -- change list items (previous, current, and next)
        "conflicts", -- git merge conflicts
        -- "cursor",       -- cursor position
        "diagnostics", -- errors, warnings, info, and hints via |vim.diagnostic|
        "folds",        -- closed folds
        -- "indent",       -- unexpected indentation characters (e.g., tabs when |expandtab| is set)
        "latestchange", -- latest change
        -- "keywords",     -- FIX, FIXME, HACK, TODO, WARN, WARNING, and XXX (see |scrollview-signs-keywords| for customization info)
        -- "loclist",      -- items on the location list
        -- "marks",
        -- "quickfix",     -- items on the quickfix list
        "search",
        -- "spell",        -- spell check items when the |'spell'| option is enabled
        -- "textwidth",    -- line lengths exceeding the value of the |'textwidth'| option, when non-zero
        "trail", -- trailing whitespace
    },

    conflicts_bottom_symbol = "⋙",
    conflicts_middle_symbol = "┄",
    conflicts_top_symbol = "⋘",
    cursor_symbol = "I",
    diagnostics_error_symbol = DIAGNOSTIC_SYMBOLS.error,
    diagnostics_hint_symbol = DIAGNOSTIC_SYMBOLS.hint,
    diagnostics_info_symbol = DIAGNOSTIC_SYMBOLS.info,
    diagnostics_warn_symbol = DIAGNOSTIC_SYMBOLS.warning,
    folds_symbol = "",
    latestchange_symbol = "Δ",
    search_symbol = "/",
    spell_symbol = "~",
    trail_symbol = CHARS.nbsp,
})

require('scrollview.contrib.gitsigns').setup({
})
