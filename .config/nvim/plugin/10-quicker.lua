vim.pack.add({ "https://github.com/stevearc/quicker.nvim" })

vim.keymap.set("n", "<leader>q", "<cmd>lua require('quicker').toggle()<CR>", { desc = "Toggle quickfix" })
vim.keymap.set(
    "n",
    "<leader>l",
    "<cmd>lua require('quicker').toggle({ loclist = true })<CR>",
    { desc = "Toggle location list" }
)
