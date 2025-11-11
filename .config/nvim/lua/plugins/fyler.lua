return {
    "A7Lavinraj/fyler.nvim",
    dependencies = {
        "nvim-tree/nvim-web-devicons",
    },
    lazy = false, -- https://github.com/A7Lavinraj/fyler.nvim/issues/174
    opts = {
        integrations = {
            icon = "nvim_web_devicons",
        },
        views = {
            finder = {
                default_explorer = true,
            },
        },
    },
    keys = {
        { "<leader>e", "<cmd>Fyler<cr>", mode = "n" },
    },
}
