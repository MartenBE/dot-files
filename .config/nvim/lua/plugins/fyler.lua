return {
    "A7Lavinraj/fyler.nvim",
    dependencies = {
        "nvim-tree/nvim-web-devicons",
    },
    lazy = false, -- https://github.com/A7Lavinraj/fyler.nvim/issues/174
    opts = {
        icon_provider = "nvim_web_devicons",
        default_explorer = true,
    },
    keys = {
        { "<leader>e", "<cmd>Fyler<cr>", mode = "n" },
    },
}
