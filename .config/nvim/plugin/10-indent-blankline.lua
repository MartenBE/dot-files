-- Theme must be set before loading the plugin.
vim.pack.add({ "https://github.com/lukas-reineke/indent-blankline.nvim" })

-- Find more char examples at `:h. ibl.config.indent.char`.
require("ibl").setup({
    indent = {
        char = "▏",
    },
    scope = {
        char = "▎",
        show_exact_scope = true,
    },
})
