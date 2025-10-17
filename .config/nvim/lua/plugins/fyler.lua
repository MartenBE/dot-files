return {
    "A7Lavinraj/fyler.nvim",
    dependencies = {
        "nvim-tree/nvim-web-devicons",
    },
    opts = {
        icon_provider = "nvim_web_devicons",
        default_explorer = true,
    },
    -- lazy = false, -- Otherwise won't work with custom keys option below? https://github.com/stevearc/oil.nvim/issues/409
    -- keys = {
    --     { "-", "<cmd>Oil<cr>", mode = "n" },
    --     { "<leader>-", "<cmd>Oil --float<cr>", mode = "n" },
    -- },
}
