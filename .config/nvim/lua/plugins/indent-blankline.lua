-- Must come **after** the colorscheme!
-- https://github.com/Mofiqul/vscode.nvim/issues/152
-- Find more char examples at `:h. ibl.config.indent.char`

return {
    "lukas-reineke/indent-blankline.nvim",
    dependencies = "Mofiqul/vscode.nvim",
    main = "ibl",
    opts = {
        indent = {
            char = "▏",
            highlight = { "IndentBlanklineChar" } -- TODO: remove after https://github.com/Mofiqul/vscode.nvim/pull/232
        },
        scope = {
            char = "▎",
            show_exact_scope = true,
            highlight = { "IndentBlanklineContextChar" } -- TODO: remove after https://github.com/Mofiqul/vscode.nvim/pull/232
        },
    },
}
