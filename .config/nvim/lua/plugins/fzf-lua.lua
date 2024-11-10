return {
    "ibhagwan/fzf-lua",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    opts = {
        -- Necessary to load the plugin: https://lazy.folke.io/developers
    },
    keys = {
        { "<leader>sf", "<cmd>FzfLua files<cr>", mode = "n" },
        { "<leader>sb", "<cmd>FzfLua blines<cr>", mode = "n" },
    },
}
