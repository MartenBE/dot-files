-- Dependency for live-preview.
vim.pack.add({ "https://github.com/ibhagwan/fzf-lua" })

require("fzf-lua").setup({
    -- https://github.com/ibhagwan/fzf-lua/wiki#keybind
    -- https://github.com/ibhagwan/fzf-lua/discussions/1612
    keymap = {
        fzf = {
            true,
            -- Select all items and add them to the quickfix list.
            ["ctrl-q"] = "select-all+accept",
        },
    },
})

vim.keymap.set("n", "<leader>fb", "<cmd>FzfLua blines<cr>", { desc = "Search in current buffer" })
vim.keymap.set("n", "<leader>fc", "<cmd>FzfLua files cwd=~/.config/nvim<cr>", { desc = "Search files in config path" })
vim.keymap.set("n", "<leader>ff", "<cmd>FzfLua files<cr>", { desc = "Search files" })
vim.keymap.set("n", "<leader>fh", "<cmd>FzfLua oldfiles<cr>", { desc = "Search file history" })
vim.keymap.set("n", "<leader>fk", "<cmd>FzfLua keymaps<cr>", { desc = "Search keymaps" })
vim.keymap.set("n", "<leader>fl", "<cmd>FzfLua lines<cr>", { desc = "Search in open buffer" })
-- https://github.com/ibhagwan/fzf-lua/wiki#whats-the-difference-between-grep-and-live_grep
-- https://github.com/ibhagwan/fzf-lua/discussions/1139
-- grep: Execute `grep` once at first, then FZF on the results (fuzzy)
-- live_grep: Execute `grep` each time the query changes (regexp)
vim.keymap.set("n", "<leader>fp", "<cmd>FzfLua live_grep<cr>", { desc = "Search in project" })
vim.keymap.set("n", "<leader>fs", "<cmd>FzfLua<cr>", { desc = "Catch all for fzf" })
