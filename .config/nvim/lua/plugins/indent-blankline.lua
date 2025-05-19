-- Must come **after** the colorscheme!
-- Find more char examples at `:h. ibl.config.indent.char`

return {
    "lukas-reineke/indent-blankline.nvim",
    dependencies = "Mofiqul/vscode.nvim",
    main = "ibl",
    opts = {
        indent = {
            char = "▏",
        },
        scope = {
            char = "▎",
            show_exact_scope = true,
        },
    },
}
