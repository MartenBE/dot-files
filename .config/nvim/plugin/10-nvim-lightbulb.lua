vim.pack.add({ "https://github.com/kosayoda/nvim-lightbulb" })

require("nvim-lightbulb").setup({
    code_lenses = true,
    autocmd = {
        enabled = true,
    },
    sign = {
        enabled = false,
    },
    virtual_text = {
        enabled = true,
        text = LSP_SYMBOLS.action,
        lens_text = LSP_SYMBOLS.code_lens,
        hl_mode = "replace",
    },
})
