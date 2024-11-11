return {
    "ibhagwan/fzf-lua",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    opts = {
        -- Necessary to load the plugin: https://lazy.folke.io/developers
    },
    keys = {
        { "<leader>sf", "<cmd>FzfLua files<cr>", mode = "n" },
        { "<leader>sc", "<cmd>FzfLua files cwd=~/.config/nvim<cr>", mode = "n" },
        { "<leader>sh", "<cmd>FzfLua oldfiles<cr>", mode = "n" },
        { "<leader>sb", "<cmd>FzfLua blines<cr>", mode = "n" },
        { "<leader>sk", "<cmd>FzfLua keymaps<cr>", mode = "n" },
    },
}
