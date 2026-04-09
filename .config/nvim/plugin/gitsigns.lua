vim.pack.add({ "https://github.com/lewis6991/gitsigns.nvim" })

require("gitsigns").setup({
    sign_priority = 100, -- So it doesn't conflixt with diagnostic signs (gitsigns left, rest (LSP, ...) right)
})

vim.keymap.set("n", "<leader>bb", ":Gitsigns blame<cr>", { desc = "Git blame" })
vim.keymap.set("n", "<leader>bl", ":Gitsigns blame_line<cr>", { desc = "Git blame (line)" })
