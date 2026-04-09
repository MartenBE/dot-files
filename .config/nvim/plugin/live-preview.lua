vim.pack.add({ "https://github.com/brianhuster/live-preview.nvim" })

vim.keymap.set("n", "<leader>ms", "<cmd>LivePreview start<cr>", { desc = "Start live preview" })
vim.keymap.set("n", "<leader>mc", "<cmd>LivePreview close<cr>", { desc = "Close live preview" })
