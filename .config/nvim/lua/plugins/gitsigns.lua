return {
    "lewis6991/gitsigns.nvim",
    lazy = false, -- Necessary, or the plugin won't start at boot: https://github.com/lewis6991/gitsigns.nvim/pull/809
    opts = {
        -- Necessary to load the plugin: https://lazy.folke.io/developers
        sign_priority = 100, -- So it doesn't conflixt with diagnostic signs (gitsigns left, rest (LSP, ...) right)
    },
    keys = {
        { "<leader>bb", ":Gitsigns blame<cr>", { mode = "n", desc = "Git blame" } },
        { "<leader>bl", ":Gitsigns blame_line<cr>", { mode = "n", desc = "Git blame (line)" } },
    },
}
