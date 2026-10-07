vim.pack.add({ "https://github.com/dstein64/nvim-scrollview" })

require("scrollview").setup({
    mode = "simple",
    visibility = "always",
    include_end_region = true, -- https://github.com/dstein64/nvim-scrollview/issues/58
    signs_scrollbar_overlap = "over",
    -- signs_max_per_row = 1,

    signs_on_startup = {
        -- "changelist",   -- change list items (previous, current, and next)
        "conflicts",    -- git merge conflicts
        -- "cursor",       -- cursor position
        "diagnostics",  -- errors, warnings, info, and hints via |vim.diagnostic|
        -- "folds",        -- closed folds
        -- "indent",       -- unexpected indentation characters (e.g., tabs when |expandtab| is set)
        "latestchange", -- latest change
        -- "keywords",     -- FIX, FIXME, HACK, TODO, WARN, WARNING, and XXX (see |scrollview-signs-keywords| for customization info)
        -- "loclist",      -- items on the location list
        -- "marks",
        -- "quickfix",     -- items on the quickfix list
        "search",
        -- "spell",        -- spell check items when the |'spell'| option is enabled
        -- "textwidth",    -- line lengths exceeding the value of the |'textwidth'| option, when non-zero
        "trail",        -- trailing whitespace
    },

    conflicts_bottom_symbol = "⋙",
    conflicts_middle_symbol = "┄",
    conflicts_top_symbol = "⋘",
    cursor_symbol = "I",
    diagnostics_error_symbol = DIAGNOSTIC_SYMBOLS.error,
    diagnostics_hint_symbol = DIAGNOSTIC_SYMBOLS.hint,
    diagnostics_info_symbol = DIAGNOSTIC_SYMBOLS.info,
    diagnostics_warn_symbol = DIAGNOSTIC_SYMBOLS.warn,
    latestchange_symbol = "Δ",
    search_symbol = "/",
    spell_symbol = "~",
})

-- scrollview_changelist_previous_symbol      *scrollview_changelist_previous_symbol*
--                        |String| specifying the symbol for the previous item
--                        changelist sign. Defaults to an upwards arrow with tip
--                        leftwards. Considered only when the plugin is loaded.
--
-- scrollview_changelist_current_symbol       *scrollview_changelist_current_symbol*
--                        |String| specifying the symbol for the current item
--                        changelist sign. Defaults to `'@'`. Considered only when
--                        the plugin is loaded.
--
-- scrollview_changelist_next_symbol          *scrollview_changelist_next_symbol*
--                        |String| specifying the symbol for the next item
--                        changelist sign. Defaults to a downwards arrow with tip
--                        rightwards. Considered only when the plugin is loaded.
--
-- scrollview_folds_symbol                    *scrollview_folds_symbol*
--                        |String| specifying the symbol for fold signs. Defaults
--                        to a right-pointing triangle. A |List| of |String|s can
--                        also be used; the symbol is selected using the index
--                        equal to the number of lines corresponding to the sign,
--                        or the last element when the retrieval would be
--                        out-of-bounds. Considered only when the plugin is
--                        loaded.
--
-- scrollview_indent_spaces_symbol            *scrollview_indent_spaces_symbol*
--                        |String| specifying the symbol for indent spaces signs.
--                        Defaults to `'-'`. Considered only when the plugin is
--                        loaded.
--
-- scrollview_indent_tabs_symbol              *scrollview_indent_tabs_symbol*
--                        |String| specifying the symbol for indent tabs signs.
--                        Defaults to `'>'`. Considered only when the plugin is
--                        loaded.
--
-- scrollview_keywords_fix_symbol             *scrollview_keywords_fix_symbol*
--                        |String| specifying the symbol for fix keyword signs.
--                        Defaults to `'F'`. Considered only when the plugin is
--                        loaded.
--
-- scrollview_keywords_hack_symbol            *scrollview_keywords_hack_symbol*
--                        |String| specifying the symbol for hack keyword signs.
--                        Defaults to `'H'`. Considered only when the plugin is
--                        loaded.
--
-- scrollview_keywords_todo_symbol            *scrollview_keywords_todo_symbol*
--                        |String| specifying the symbol for todo keyword signs.
--                        Defaults to `'T'`. Considered only when the plugin is
--                        loaded.
--
-- scrollview_keywords_warn_symbol            *scrollview_keywords_warn_symbol*
--                        |String| specifying the symbol for warn keyword signs.
--                        Defaults to `'W'`. Considered only when the plugin is
--                        loaded.
--
-- scrollview_keywords_xxx_symbol             *scrollview_keywords_xxx_symbol*
--                        |String| specifying the symbol for xxx keyword signs.
--                        Defaults to `'X'`. Considered only when the plugin is
--                        loaded.
--
-- scrollview_loclist_symbol                  *scrollview_loclist_symbol*
--                        |String| specifying the symbol for loclist signs.
--                        Defaults to a small circle. A |List| of |String|s can also
--                        be used; the symbol is selected using the index equal
--                        to the number of lines corresponding to the sign, or
--                        the last element when the retrieval would be
--                        out-of-bounds. Considered only when the plugin is
--                        loaded.
--
-- scrollview_quickfix_symbol                 *scrollview_quickfix_symbol*
--                        |String| specifying the symbol for quickfix signs.
--                        Defaults to a small circle. A |List| of |String|s can also
--                        be used; the symbol is selected using the index equal
--                        to the number of lines corresponding to the sign, or
--                        the last element when the retrieval would be
--                        out-of-bounds. Considered only when the plugin is
--                        loaded.
--
-- scrollview_textwidth_symbol                *scrollview_textwidth_symbol*
--                        |String| specifying the symbol for textwidth signs.
--                        Defaults to a right-pointing double angle quotation
--                        mark. A |List| of |String|s can also be used; the symbol is
--                        selected using the index equal to the number of lines
--                        corresponding to the sign, or the last element when the
--                        retrieval would be out-of-bounds. Considered only when
--                        the plugin is loaded.
--
-- scrollview_trail_symbol                    *scrollview_trail_symbol*
--                        |String| specifying the symbol for trail signs. Defaults
--                        to an outlined square. A |List| of |String|s can also be
--                        used; the symbol is selected using the index equal to
--                        the number of lines corresponding to the sign, or the
--                        last element when the retrieval would be out-of-bounds.
--                        Considered only when the plugin is loaded.
