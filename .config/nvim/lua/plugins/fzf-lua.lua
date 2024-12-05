return {
    "ibhagwan/fzf-lua",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    opts = {
        -- Necessary to load the plugin: https://lazy.folke.io/developers
    },
    keys = {
        { "<leader>sb", "<cmd>FzfLua blines<cr>", mode = "n" },
        { "<leader>sc", "<cmd>FzfLua files cwd=~/.config/nvim<cr>", mode = "n" },
        { "<leader>sf", "<cmd>FzfLua files<cr>", mode = "n" },
        { "<leader>sg", "<cmd>FzfLua live_grep<cr>", mode = "n" },
        { "<leader>sh", "<cmd>FzfLua oldfiles<cr>", mode = "n" },
        { "<leader>sk", "<cmd>FzfLua keymaps<cr>", mode = "n" },
        { "<leader>sp", "<cmd>FzfLua grep_project<cr>", mode = "n" },
        { "<leader>ss", "<cmd>FzfLua<cr>", mode = "n" }, -- Catch all
    },
}

-- https://github.com/ibhagwan/fzf-lua/wiki#whats-the-difference-between-grep-and-live_grep
-- grep: Execute `grep` once at first, then FZF on the results
-- live_grep: Execute `grep` each time the query changes
